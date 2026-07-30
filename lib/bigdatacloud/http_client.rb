require "net/http"
require "json"
require "uri"

module BigDataCloud
  # Lightweight Net::HTTP wrapper. Thread-safe — each request opens its own connection.
  class HttpClient
    BASE_URL = "https://api-bdc.net/data/"
    TIMEOUT  = 30

    # User-Agent identifying official SDK traffic to BigDataCloud,
    # e.g. "bigdatacloud-ruby/1.0.1 (Ruby 3.3.0)".
    USER_AGENT = "bigdatacloud-ruby/#{BigDataCloud::VERSION} (Ruby #{RUBY_VERSION})".freeze

    def initialize(api_key)
      @api_key = api_key
    end

    def get(endpoint, params = {})
      params = params.merge(key: @api_key).reject { |_, v| v.nil? || v.to_s.empty? }
      uri = URI("#{BASE_URL}#{endpoint}")
      uri.query = URI.encode_www_form(params)

      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl     = true
      http.read_timeout = TIMEOUT
      http.open_timeout = TIMEOUT

      request = Net::HTTP::Get.new(uri)
      request["Accept"] = "application/json"
      request["User-Agent"] = USER_AGENT
      # Net::HTTP sets Accept-Encoding and decompresses transparently when the
      # header is left unset, so we deliberately do not set it here.

      response = http.request(request)

      unless response.is_a?(Net::HTTPSuccess)
        body = response.body.to_s
        description = describe_error(body)
        message = if description
                    "BigDataCloud API error #{response.code} on '#{endpoint}': #{description}"
                  else
                    "BigDataCloud API error #{response.code} on '#{endpoint}'."
                  end

        raise BigDataCloud::Error.new(
          message,
          status_code: response.code.to_i,
          response_body: body,
          api_description: description
        )
      end

      begin
        JSON.parse(response.body)
      rescue JSON::ParserError => e
        raise BigDataCloud::Error.new(
          "Could not decode the response from '#{endpoint}'. " \
          "The API returned a payload that was not valid JSON.",
          status_code: response.code.to_i,
          response_body: response.body.to_s
        )
      end
    end

    private

    # Extract the API's own "description" field from an error payload.
    # BigDataCloud REST errors are shaped: {"status":403,"description":"..."}
    def describe_error(body)
      return nil if body.nil? || body.empty?

      parsed = JSON.parse(body)
      value = parsed.is_a?(Hash) ? parsed["description"] : nil
      value.is_a?(String) && !value.empty? ? value : nil
    rescue JSON::ParserError
      nil # Non-JSON error body — fall back to the generic message.
    end
  end
end
