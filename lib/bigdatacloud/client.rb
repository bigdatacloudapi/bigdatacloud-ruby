# frozen_string_literal: true

module BigDataCloud
  # Official Ruby client for the BigDataCloud keyed APIs.
  #
  # Create one client and reuse it. The key is read from BIGDATACLOUD_API_KEY
  # or passed to the constructor, then sent in the x-bdc-key header.
  #
  # @example
  #   client = BigDataCloud::Client.from_environment
  #   geo = client.ip_geolocation.get(ip: BigDataCloud::EXAMPLE_IP)
  #   puts "#{geo.country.name}, #{geo.location.city}"
  class Client
    attr_reader :ip_geolocation, :reverse_geocoding, :verification, :network_engineering

    def initialize(api_key, base_url: HttpClient::DEFAULT_BASE_URL, timeout: HttpClient::DEFAULT_TIMEOUT,
                   max_retries: HttpClient::DEFAULT_MAX_RETRIES, http: nil, sleeper: nil)
      stripped = api_key.to_s.strip
      if stripped.empty?
        raise ConfigurationError, "api_key must not be empty"
      end

      transport = http || HttpClient.new(
        stripped,
        base_url: base_url,
        timeout: timeout,
        max_retries: max_retries,
        sleeper: sleeper
      )
      @http = transport
      @ip_geolocation = Api::IpGeolocation.new(transport)
      @reverse_geocoding = Api::ReverseGeocoding.new(transport)
      @verification = Api::Verification.new(transport)
      @network_engineering = Api::NetworkEngineering.new(transport)
    end

    # Builds a client from the BIGDATACLOUD_API_KEY environment variable.
    def self.from_environment(**options)
      key = ENV.fetch("BIGDATACLOUD_API_KEY", nil)
      if key.nil? || key.strip.empty?
        raise ConfigurationError, "BIGDATACLOUD_API_KEY environment variable is not set"
      end

      new(key, **options)
    end

    # Low-level GET for a path under /data/ that this client does not wrap yet.
    # Returns the parsed JSON without dropping unknown fields.
    def request(path, params = {})
      @http.get(path, params)
    end

    # Closes the kept-alive connection.
    def close
      @http.close if @http.respond_to?(:close)
    end
  end
end
