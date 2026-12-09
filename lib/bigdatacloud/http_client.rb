# frozen_string_literal: true

require "json"
require "net/http"
require "openssl"
require "uri"
require "zlib"

module BigDataCloud
  # Net::HTTP transport. One connection is kept alive and guarded by a mutex.
  # A client is safe to share across threads and runs one request at a time.
  # The API key is sent only in the x-bdc-key header.
  class HttpClient
    DEFAULT_BASE_URL = "https://api-bdc.net"
    DEFAULT_TIMEOUT = 30
    DEFAULT_MAX_RETRIES = 2
    # The live 403 body for a missing, invalid, blacklisted or not-entitled key.
    GENERIC_DENIED = "access denied or your quota limit has been exceeded"
    LOOPBACK_HOSTS = %w[localhost 127.0.0.1 ::1].freeze
    NETWORK_ERRORS = [
      Timeout::Error,
      SocketError,
      SystemCallError,
      EOFError,
      OpenSSL::SSL::SSLError,
      IOError,
      Net::ProtocolError
    ].freeze
    PROTOCOL_ERRORS = [
      Net::HTTPBadResponse,
      Net::HTTPHeaderSyntaxError,
      Zlib::DataError
    ].freeze

    # Caps every socket wait at the attempt deadline, so a slow drip cannot
    # reset Net::HTTP's per-read timeout and run past the budget.
    module DeadlineWait
      def wait_readable(timeout = nil)
        super(deadline_limit(timeout))
      end

      def wait_writable(timeout = nil)
        super(deadline_limit(timeout))
      end

      private

      def deadline_limit(timeout)
        remaining = @bdc_deadline - Process.clock_gettime(Process::CLOCK_MONOTONIC)
        raise Net::ReadTimeout.new(self) if remaining <= 0

        timeout.nil? ? remaining : [timeout.to_f, remaining].min
      end
    end

    # Identifies official SDK traffic, for example
    # "bigdatacloud-ruby/2.0.0 (Ruby 3.3.6)".
    USER_AGENT = "bigdatacloud-ruby/#{BigDataCloud::VERSION} (Ruby #{RUBY_VERSION})".freeze

    attr_reader :base_url, :timeout, :max_retries

    def initialize(api_key, base_url: DEFAULT_BASE_URL, timeout: DEFAULT_TIMEOUT,
                   max_retries: DEFAULT_MAX_RETRIES, sleeper: nil)
      @api_key = api_key.to_s.strip
      if @api_key.empty?
        raise ConfigurationError, "api_key must not be empty"
      end
      unless @api_key.match?(/\A[\x21-\x7E]+\z/)
        raise ConfigurationError, "api_key contains a character that is not allowed"
      end

      @base_url = normalise_base_url(base_url)
      @timeout = positive_number(timeout, "timeout")
      @max_retries = non_negative_integer(max_retries, "max_retries")
      @sleeper = sleeper || ->(seconds) { sleep(seconds) }
      @mutex = Mutex.new
      @connection = nil
      @origin = nil
      @pid = nil
    end

    # Prints the base URL, timeout and retry budget. The API key is omitted.
    def inspect
      "#<#{self.class} base_url=#{@base_url.inspect} timeout=#{@timeout} max_retries=#{@max_retries}>"
    end

    def pretty_print(printer)
      printer.text(inspect)
    end

    # Closes the kept-alive connection. Safe to call more than once.
    def close
      @mutex.synchronize { finish_connection }
    end

    # GETs a path under /data/ and returns the parsed JSON.
    # Optional parameters that are nil or blank are omitted.
    # At most max_retries extra attempts run, and only for network errors and
    # any HTTP 5xx. The default budget is three attempts in total.
    def get(path, params = {})
      uri = build_uri(path, params)
      tries = 0
      safe_path = request_path(path)

      loop do
        tries += 1
        begin
          response = execute(uri)
        rescue *PROTOCOL_ERRORS => e
          raise server_protocol_error(e, safe_path)
        rescue *NETWORK_ERRORS => e
          if tries <= @max_retries
            pause(tries)
            next
          end
          raise network_error(e, safe_path)
        end

        code = response.code.to_i
        if code >= 500 && code <= 599 && tries <= @max_retries
          pause(tries)
          next
        end

        return decode_success(response, safe_path) if response.is_a?(Net::HTTPSuccess)

        raise error_from_response(response, safe_path)
      end
    end

    private

    def normalise_base_url(base_url)
      uri = URI(base_url.to_s)
      unless uri.is_a?(URI::HTTP) && uri.host
        raise ConfigurationError, "base_url must be an https URL"
      end
      if uri.scheme == "http"
        unless loopback_host?(uri.host)
          raise ConfigurationError, "base_url must be https"
        end
      elsif uri.scheme != "https"
        raise ConfigurationError, "base_url must be https"
      end
      if uri.path && !uri.path.empty? && uri.path != "/"
        raise ConfigurationError, "base_url must not include a path"
      end

      host = uri.host
      host = "[#{host}]" if host.include?(":")
      root = "#{uri.scheme}://#{host}"
      root += ":#{uri.port}" if uri.port != uri.default_port
      root
    rescue URI::InvalidURIError
      raise ConfigurationError, "base_url must be an https URL"
    end

    def loopback_host?(host)
      name = host.to_s.downcase
      name = name[1..-2] if name.start_with?("[") && name.end_with?("]")
      LOOPBACK_HOSTS.include?(name)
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
      when Float then format_float(value)
      else value
      end
    end

    # Float#to_s uses exponent form for small values. Send a plain decimal.
    def format_float(value)
      text = value.to_s
      return text unless text.match?(/[eE]/)

      match = text.match(/\A(-?)(\d+(?:\.\d+)?)[eE]([+-]?\d+)\z/)
      return text unless match

      sign = match[1]
      whole, frac = match[2].split(".", 2)
      frac = "" if frac.nil?
      numerals = whole + frac
      exponent = match[3].to_i - frac.length
      plain = if exponent >= 0
                numerals + ("0" * exponent)
              else
                point = numerals.length + exponent
                if point > 0
                  numerals.dup.insert(point, ".")
                else
                  "0." + ("0" * -point) + numerals
                end
              end
      plain = plain.sub(/(\.\d*?)0+\z/, '\1').sub(/\.\z/, "")
      "#{sign}#{plain}"
    end

    def execute(uri)
      deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + @timeout
      @mutex.synchronize do
        done = false
        begin
          http = connection_for(uri, deadline)
          request = Net::HTTP::Get.new(uri)
          request["Accept"] = "application/json"
          request["User-Agent"] = USER_AGENT
          request["x-bdc-key"] = @api_key
          apply_timeouts(http, deadline)
          arm_deadline(http, deadline)
          response = http.request(request) do |incoming|
            read_full_body(http, incoming, deadline)
          end
          done = true
          response
        ensure
          # Timeout.timeout and Thread#kill raise exceptions that are not
          # StandardError. Drop the socket unless this attempt finished, so
          # the next call cannot read this attempt's response.
          finish_connection unless done
        end
      end
    end

    def connection_for(uri, deadline)
      # After fork the descriptor is shared with the parent. Drop it without
      # closing, then connect again, so workers do not share one socket.
      if @pid && @pid != Process.pid
        @connection = nil
        @origin = nil
        @pid = nil
      end

      ssl = uri.scheme == "https"
      origin = [uri.host, uri.port, ssl]
      if @connection&.started? && @origin == origin
        apply_timeouts(@connection, deadline)
        arm_deadline(@connection, deadline)
        return @connection
      end

      finish_connection
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = ssl
      # Net::HTTP retries an idempotent request once on its own. Leave that at
      # zero so max_retries on this client is the only retry budget.
      http.max_retries = 0
      http.keep_alive_timeout = 30
      apply_timeouts(http, deadline)
      http.start
      arm_deadline(http, deadline)
      @connection = http
      @origin = origin
      @pid = Process.pid
      http
    end

    def apply_timeouts(http, deadline)
      remaining = deadline - Process.clock_gettime(Process::CLOCK_MONOTONIC)
      raise Net::ReadTimeout.new(deadline) if remaining <= 0

      http.open_timeout = remaining
      http.read_timeout = remaining
      http.write_timeout = remaining
    end

    def arm_deadline(http, deadline)
      socket = http.instance_variable_get(:@socket)
      return unless socket

      io = socket.io
      io = io.to_io if io.respond_to?(:to_io)
      io.instance_variable_set(:@bdc_deadline, deadline)
      return if io.singleton_class.ancestors.include?(DeadlineWait)

      io.singleton_class.prepend(DeadlineWait)
    end

    def read_full_body(http, response, deadline)
      chunks = []
      response.read_body do |chunk|
        chunks << chunk
        apply_timeouts(http, deadline)
        arm_deadline(http, deadline)
      end
      response.body = chunks.join
    end

    def finish_connection
      http = @connection
      @connection = nil
      @origin = nil
      @pid = nil
      return unless http&.started?

      http.finish
    rescue StandardError
      nil
    end

    def decode_success(response, path)
      parsed = parse_json(response.body.to_s)
      # Raise outside the parser rescue. Raising inside it would keep the
      # JSON::ParserError as #cause, and that message includes the raw body.
      raise decode_error(response, path) unless parsed.is_a?(Hash)

      parsed
    end

    # Returns the parsed value, or nil when the body is empty or not JSON.
    # The parser error is discarded so it cannot become another error's cause.
    def parse_json(body)
      return nil if body.strip.empty?

      JSON.parse(body)
    rescue JSON::ParserError
      nil
    end

    def decode_error(response, path)
      Error.new(
        "Could not decode the response from '#{path}'. The body was not a JSON object.",
        kind: "Server",
        status_code: response.code.to_i,
        path: path,
        response_body: redact(response.body.to_s)
      )
    end

    def error_from_response(response, path)
      raw_body = response.body.to_s
      code = response.code.to_i
      if code >= 300 && code < 400
        return Error.new(
          "unexpected redirect",
          kind: "Server",
          status_code: code,
          path: path,
          response_body: redact(raw_body)
        )
      end

      description = extract_description(raw_body)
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

    def server_protocol_error(_error, path)
      Error.new(
        "Could not decode the response from '#{path}'.",
        kind: "Server",
        path: path
      )
    end

    def extract_description(body)
      return nil if body.nil? || body.empty?

      parsed = parse_json(body)
      return nil unless parsed.is_a?(Hash)

      value = parsed["description"]
      value.is_a?(String) && !value.empty? ? value : nil
    end

    def classify(code, description)
      case code
      when 404 then "NotFound"
      when 403 then classify_forbidden(description)
      when 500..599 then "Server"
      else
        # 400, 401, 405, 429 and every other 4xx. 3xx is handled earlier.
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

      value.gsub(@api_key) { "[redacted]" }
    end

    def pause(tries)
      delay = 0.2 * (2**(tries - 1)) + rand * 0.05
      @sleeper.call(delay)
    end
  end
end
