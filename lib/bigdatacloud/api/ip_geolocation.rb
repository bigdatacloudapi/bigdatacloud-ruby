# frozen_string_literal: true

module BigDataCloud
  module Api
    # IP Geolocation package. Twelve keyed endpoints.
    class IpGeolocation
      include Request
      include SafeInspect

      def initialize(http)
        @http = http
      end

      # Geolocation for an IP address. Omit +ip+ to geolocate the caller.
      def get(ip: nil, locality_language: nil)
        fetch("ip-geolocation", "ip" => ip, "localityLanguage" => locality_language)
      end

      # Geolocation plus the confidence-area polygon list.
      def get_with_confidence_area(ip: nil, locality_language: nil)
        fetch(
          "ip-geolocation-with-confidence",
          "ip" => ip, "localityLanguage" => locality_language
        )
      end

      # Geolocation, confidence area and hazard report.
      def get_full(ip: nil, locality_language: nil)
        fetch("ip-geolocation-full", "ip" => ip, "localityLanguage" => locality_language)
      end

      # Country for an IP address, including the surrounding response fields.
      def get_country_by_ip(ip: nil, locality_language: nil)
        fetch("country-by-ip", "ip" => ip, "localityLanguage" => locality_language)
      end

      # Country reference data for an ISO code such as "AU".
      def get_country_info(code, locality_language: nil)
        fetch(
          "country-info",
          "code" => Params.required!(code, "code"),
          "localityLanguage" => locality_language
        )
      end

      # Hazard and hosting signals for an IP address.
      # +is_anycast+ is nil when the server omits it.
      def get_hazard_report(ip: nil)
        fetch("hazard-report", "ip" => ip)
      end

      # Risk band for sign-up and checkout flows.
      def get_user_risk(ip: nil)
        fetch("user-risk", "ip" => ip)
      end

      # Short ASN record. +asn+ is the prefixed number, for example "AS14618".
      def get_asn_info(asn, locality_language: nil)
        fetch(
          "asn-info",
          "asn" => Params.required!(asn, "asn"),
          "localityLanguage" => locality_language
        )
      end

      # Network registration for an IP address. +ip+ may be positional or a keyword.
      def get_network_by_ip(*positional, ip: nil, locality_language: nil)
        ip = one_positional(positional, ip, "ip")
        fetch("network-by-ip", "ip" => ip, "localityLanguage" => locality_language)
      end

      # Time zone for an IANA identifier such as "Australia/Adelaide".
      def get_timezone_by_iana_id(time_zone_id, utc_reference: nil)
        fetch(
          "timezone-info",
          "timeZoneId" => Params.required!(time_zone_id, "timeZoneId"),
          "utcReference" => Params.integer!(utc_reference, "utcReference")
        )
      end

      # Time zone for an IP address.
      def get_timezone_by_ip(ip: nil, utc_reference: nil)
        fetch(
          "timezone-by-ip",
          "ip" => ip,
          "utcReference" => Params.integer!(utc_reference, "utcReference")
        )
      end

      # Device, OS and browser details for a User-Agent string.
      def parse_user_agent(user_agent_raw)
        fetch(
          "user-agent-info",
          "userAgentRaw" => Params.required!(user_agent_raw, "userAgentRaw")
        )
      end

      private

      def one_positional(positional, keyword_value, name)
        if positional.length > 1 || (positional.any? && !keyword_value.nil?)
          raise ConfigurationError, "#{name} must be passed once"
        end
        return positional.first unless positional.empty?

        keyword_value
      end
    end
  end
end
