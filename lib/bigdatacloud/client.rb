module BigDataCloud
  # Official Ruby client for BigDataCloud APIs.
  #
  # Thread-safe — create once and reuse across your application.
  #
  # @example
  #   client = BigDataCloud::Client.from_environment
  #   geo = client.ip_geolocation.get(ip: "1.1.1.1")
  #   puts "#{geo.location.city}, #{geo.country.name}"
  class Client
    attr_reader :ip_geolocation, :reverse_geocoding, :verification, :network_engineering

    def initialize(api_key, timeout: 30)
      raise ArgumentError, "api_key must not be empty" if api_key.to_s.strip.empty?
      http = HttpClient.new(api_key)
      @ip_geolocation      = Api::IpGeolocation.new(http)
      @reverse_geocoding   = Api::ReverseGeocoding.new(http)
      @verification        = Api::Verification.new(http)
      @network_engineering = Api::NetworkEngineering.new(http)
    end

    # Creates a client reading the API key from the +BIGDATACLOUD_API_KEY+ environment variable.
    #
    # @raise [RuntimeError] if the environment variable is not set.
    def self.from_environment
      key = ENV["BIGDATACLOUD_API_KEY"]
      raise "BIGDATACLOUD_API_KEY environment variable is not set. " \
            "Set it with: export BIGDATACLOUD_API_KEY=your-key-here" if key.to_s.strip.empty?
      new(key)
    end
  end
end
