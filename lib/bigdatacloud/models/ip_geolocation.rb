module BigDataCloud
  module Models
    class IpGeolocationResponse < Base
      attr_accessor :ip, :last_updated
      attr_model       :country,  CountryInfo
      attr_model       :location, Location
      attr_model       :network,  Network
    end

    class IpGeolocationWithConfidenceAreaResponse < Base
      attr_accessor :ip, :confidence, :last_updated
      attr_model       :country,         CountryInfo
      attr_model       :location,        Location
      attr_model       :network,         Network
      attr_model_array :confidence_area, GeoPoint
    end

    class IpGeolocationFullResponse < Base
      attr_accessor :ip, :confidence, :security_threat, :last_updated
      attr_model       :country,         CountryInfo
      attr_model       :location,        Location
      attr_model       :network,         Network
      attr_model       :hazard_report,   HazardReport
      attr_model_array :confidence_area, GeoPoint
    end

    class UserAgentResponse < Base
      attr_accessor :user_agent_raw, :user_agent_display, :user_agent,
                    :device, :os, :is_mobile, :is_spider
    end
  end
end
