module BigDataCloud
  module Api
    # IP Geolocation package — 13 endpoints.
    class IpGeolocation
      def initialize(http)
        @http = http
      end

      # Returns geolocation data for an IP address. Pass nil to use the caller's IP.
      def get(ip: nil, locality_language: "en")
        Models::IpGeolocationResponse.new(
          @http.get("ip-geolocation", { ip: ip, localityLanguage: locality_language })
        )
      end

      # Returns geolocation including confidence area polygon(s).
      def get_with_confidence_area(ip: nil, locality_language: "en")
        Models::IpGeolocationWithConfidenceAreaResponse.new(
          @http.get("ip-geolocation-with-confidence", { ip: ip, localityLanguage: locality_language })
        )
      end

      # Returns full geolocation including confidence area and hazard report.
      def get_full(ip: nil, locality_language: "en")
        Models::IpGeolocationFullResponse.new(
          @http.get("ip-geolocation-full", { ip: ip, localityLanguage: locality_language })
        )
      end

      # Returns country information for an IP address.
      def get_country_by_ip(ip: nil, locality_language: "en")
        data = @http.get("country-by-ip", { ip: ip, localityLanguage: locality_language })
        Models::CountryInfo.new(data["country"] || data)
      end

      # Returns detailed information about a country by ISO code.
      def get_country_info(country_code, locality_language: "en")
        Models::CountryInfo.new(
          @http.get("country-info", { code: country_code, localityLanguage: locality_language })
        )
      end

      # Returns a list of all countries with full details.
      def get_all_countries(locality_language: "en")
        data = @http.get("countries", { localityLanguage: locality_language })
        Array(data).map { |c| Models::CountryInfo.new(c) }
      end

      # Returns a detailed hazard and threat report for an IP address.
      def get_hazard_report(ip: nil)
        Models::HazardReport.new(@http.get("hazard-report", { ip: ip }))
      end

      # Returns a risk assessment suitable for e-commerce and sign-up flows.
      def get_user_risk(ip: nil)
        Models::UserRisk.new(@http.get("user-risk", { ip: ip }))
      end

      # Returns short ASN information (no peers/transit lists).
      def get_asn_info(asn, locality_language: "en")
        Models::AsnInfoResponse.new(
          @http.get("asn-info", { asn: asn, localityLanguage: locality_language })
        )
      end

      # Returns detailed network information for an IP address.
      def get_network_by_ip(ip, locality_language: "en")
        Models::NetworkByIpResponse.new(
          @http.get("network-by-ip", { ip: ip, localityLanguage: locality_language })
        )
      end

      # Returns timezone information for an IANA timezone ID (e.g. "Australia/Sydney").
      def get_timezone_by_iana_id(iana_time_zone_id)
        Models::TimezoneResponse.new(
          @http.get("timezone-info", { timeZoneId: iana_time_zone_id })
        )
      end

      # Returns timezone information for an IP address.
      def get_timezone_by_ip(ip: nil)
        Models::TimezoneResponse.new(@http.get("timezone-by-ip", { ip: ip }))
      end

      # Parses a User-Agent string into device, OS and browser info.
      def parse_user_agent(user_agent_string)
        raise ArgumentError, "user_agent_string must not be empty" if user_agent_string.to_s.strip.empty?
        Models::UserAgentResponse.new(
          @http.get("user-agent-info", { userAgentRaw: user_agent_string })
        )
      end
    end
  end
end
