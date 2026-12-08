# frozen_string_literal: true

require "json"
require "net/http"
require "openssl"
require "uri"

module BigDataCloud
  # Net::HTTP transport. One connection is kept alive and guarded by a mutex,
  # so a client can be shared across threads. The API key is sent only in the
  # x-bdc-key header.
  class HttpClient
    DEFAULT_BASE_URL = "https://api-bdc.net"
    DEFAULT_TIMEOUT = 30
    DEFAULT_MAX_RETRIES = 2
    RETRYABLE_STATUSES = [500, 502, 503, 504].freeze
    # The live 403 body for a missing, invalid, blacklisted or not-entitled key.
    GENERIC_DENIED = "access denied or your quota limit has been exceeded"
    NETWORK_ERRORS = [
      Timeout::Error,
      SocketError,
      SystemCallError,
      EOFError,
      OpenSSL::SSL::SSLError,
      IOError,
      Net::ProtocolError
    ].freeze

    # Identifies official SDK traffic, for example
    # "bigdatacloud-ruby/2.0.0 (Ruby 3.3.6)".
    USER_AGENT = "bigdatacloud-ruby/#{BigDataCloud::VERSION} (Ruby #{RUBY_VERSION})".freeze

    def initialize(api_key, base_url: DEFAULT_BASE_URL, timeout: DEFAULT_TIMEOUT,
                   max_retries: DEFAULT_MAX_RETRIES, sleeper: nil)
      @api_key = api_key.to_s.strip
      if @api_key.empty?
        raise ConfigurationError, "api_key must not be empty"
      end

      @base_url = normalise_base_url(base_url)
      @timeout = positive_number(timeout, "timeout")
      @max_retries = non_negative_integer(max_retries, "max_retries")
      @sleeper = sleeper || ->(seconds) { sleep(seconds) }
      @mutex = Mutex.new
      @connection = nil
      @origin = nil
    end

    # Closes the kept-alive connection. Safe to call more than once.
    def close
      @mutex.synchronize { finish_connection }
    end

    # GETs a path under /data/ and returns the parsed JSON.
    # Optional parameters that are nil or blank are omitted.
    def get(path, params = {})
      uri = build_uri(path, params)
      tries = 0

      loop do
        tries += 1
        begin
          response = execute(uri)
        rescue *NETWORK_ERRORS => e
          if tries <= @max_retries
            pause(tries)
            next
          end
          raise network_error(e, request_path(path))
        end

        code = response.code.to_i
        if RETRYABLE_STATUSES.include?(code) && tries <= @max_retries
          pause(tries)
          next
        end

        return decode_success(response, request_path(path)) if response.is_a?(Net::HTTPSuccess)

        raise error_from_response(response, request_path(path))
      end
    end

    private

    def normalise_base_url(base_url)
      uri = URI(base_url.to_s)
      unless uri.is_a?(URI::HTTP) && uri.host
        raise ConfigurationError, "base_url must be an http or https URL"
      end
      if uri.path && !uri.path.empty? && uri.path != "/"
        raise ConfigurationError, "base_url must not include a path"
      end

      root = "#{uri.scheme}://#{uri.host}"
      root += ":#{uri.port}" if uri.port != uri.default_port
      root
    rescue URI::InvalidURIError
      raise ConfigurationError, "base_url must be an http or https URL"
    end

    def positive_number(value, name)
      number = Float(value)
      unless number.finite? && number.positive?
        raise ConfigurationError, "#{name} must be greater than 0"
      end
      number
    rescue ArgumentError, TypeError
      raise ConfigurationError, "#{name} must be a number"
    end

    def non_negative_integer(value, name)
      unless value.is_a?(Integer) && value >= 0
        raise ConfigurationError, "#{name} must be a non-negative integer"
      end
      value
    end

    def build_uri(path, params)
      rel = request_path(path)
      query = encode_params(params)
      uri = URI("#{@base_url}#{rel}")
      uri.query = query unless query.empty?
      uri
    end

    def request_path(path)
      rel = path.to_s
      raise ConfigurationError, "path must stay under /data/" if rel.strip.empty?

      rel = "/#{rel}" unless rel.start_with?("/")
      if rel.include?("?") || rel.include?("#") || rel.include?("\\") || rel.include?("..")
        raise ConfigurationError, "path must stay under /data/"
      end
      unless rel.start_with?("/data/")
        raise ConfigurationError, "path must stay under /data/"
      end
      rel
    end

    def encode_params(params)
      pairs = []
      params.each do |key, value|
        name = key.to_s
        if name.casecmp("key").zero?
          raise ConfigurationError, "pass the API key to the client; it is sent as a header"
        end
        next if value.nil?
        next if value.is_a?(String) && value.strip.empty?

        pairs << [name, format_param(value)]
      end
      URI.encode_www_form(pairs)
    end

    def format_param(value)
      case value
      when true then "true"
      when false then "false"
      else value
      end
    end

    def execute(uri)
      @mutex.synchronize do
        http = connection_for(uri)
        request = Net::HTTP::Get.new(uri)
        request["Accept"] = "application/json"
        request["User-Agent"] = USER_AGENT
        request["x-bdc-key"] = @api_key
        begin
          http.request(request)
        rescue *NETWORK_ERRORS
          finish_connection
          raise
        end
      end
    end

    def connection_for(uri)
      ssl = uri.scheme == "https"
      origin = [uri.host, uri.port, ssl]
      return @connection if @connection&.started? && @origin == origin

      finish_connection
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = ssl
      http.read_timeout = @timeout
      http.open_timeout = @timeout
      # Net::HTTP retries an idempotent request once on its own. Leave that at
      # zero so max_retries on this client is the only retry budget.
      http.max_retries = 0
      http.keep_alive_timeout = 30
      http.start
      @connection = http
      @origin = origin
      http
    end

    def finish_connection
      http = @connection
      @connection = nil
      @origin = nil
      return unless http&.started?

      http.finish
    rescue StandardError
      nil
    end

    def decode_success(response, path)
      JSON.parse(response.body.to_s)
    rescue JSON::ParserError
      raise Error.new(
        "Could not decode the response from '#{path}'. The body was not valid JSON.",
        kind: "Server",
        status_code: response.code.to_i,
        path: path,
        response_body: redact(response.body.to_s)
      )
    end

    def error_from_response(response, path)
      raw_body = response.body.to_s
      description = extract_description(raw_body)
      code = response.code.to_i
      kind = classify(code, description)
      safe_description = description.nil? ? nil : redact(description)
      message = if safe_description
                  "BigDataCloud API error #{code} on '#{path}': #{safe_description}"
                else
                  "BigDataCloud API error #{code} on '#{path}'."
                end
      Error.new(
        message,
        kind: kind,
        status_code: code,
        description: safe_description,
        path: path,
        response_body: redact(raw_body)
      )
    end

    def network_error(error, path)
      Error.new(
        "Network error calling '#{path}': #{error.class}",
        kind: "Network",
        path: path
      )
    end

    def extract_description(body)
      return nil if body.nil? || body.empty?

      parsed = JSON.parse(body)
      return nil unless parsed.is_a?(Hash)

      value = parsed["description"]
      value.is_a?(String) && !value.empty? ? value : nil
    rescue JSON::ParserError
      nil
    end

    def classify(code, description)
      case code
      when 404 then "NotFound"
      when 400, 401, 405 then "InvalidRequest"
      when 403 then classify_forbidden(description)
      when 500..599 then "Server"
      else
        code >= 400 && code < 500 ? "InvalidRequest" : "Server"
      end
    end

    # "monthly" and "reached" together mean the monthly quota is used up.
    # The generic access-denied sentence means the key is missing, invalid,
    # blacklisted or not entitled. Any other 403 is AccessDenied. The word
    # "quota" on its own decides nothing.
    def classify_forbidden(description)
      text = description.to_s.downcase
      return "QuotaExceeded" if text.include?("monthly") && text.include?("reached")
      return "InvalidKey" if text.include?(GENERIC_DENIED)

      "AccessDenied"
    end

    def redact(text)
      value = text.to_s
      return value if @api_key.empty? || !value.include?(@api_key)

      replacement = @api_key.length <= 4 ? "…" : "#{@api_key[0, 4]}…"
      value.gsub(@api_key) { replacement }
    end

    def pause(tries)
      delay = 0.2 * (2**(tries - 1)) + rand * 0.05
      @sleeper.call(delay)
    end
  end
end
