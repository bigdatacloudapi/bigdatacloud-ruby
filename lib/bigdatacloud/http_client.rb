require "net/http"
require "json"
require "uri"

module BigDataCloud
  # Lightweight Net::HTTP wrapper. Thread-safe — each request opens its own connection.
  class HttpClient
    BASE_URL = "https://api-bdc.net/data/"
    TIMEOUT  = 30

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

      response = http.request(request)

      unless response.is_a?(Net::HTTPSuccess)
        raise BigDataCloud::Error.new(
          "BigDataCloud API error #{response.code} on '#{endpoint}'.",
          status_code: response.code.to_i,
          response_body: response.body.to_s
        )
      end

      JSON.parse(response.body)
    end
  end
end
