# frozen_string_literal: true

# Typed response classes, one per endpoint shape.
# Generated from endpoints.json. Do not edit by hand;
# update it when endpoints.json changes.
module BigDataCloud
  module Models
    class AsnInfoResponse < Response
      ENDPOINT_ID = "asn-info"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class CountryByIpResponse < Response
      ENDPOINT_ID = "country-by-ip"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class CountryInfo < Response
      ENDPOINT_ID = "country-info"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class HazardReport < Response
      ENDPOINT_ID = "hazard-report"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class IpGeolocationResponse < Response
      ENDPOINT_ID = "ip-geolocation"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class IpGeolocationFullResponse < Response
      ENDPOINT_ID = "ip-geolocation-full"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class IpGeolocationWithConfidenceAreaResponse < Response
      ENDPOINT_ID = "ip-geolocation-with-confidence"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class NetworkByIpResponse < Response
      ENDPOINT_ID = "network-by-ip"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class TimezoneResponse < Response
      ENDPOINT_ID = "timezone-by-ip"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class UserAgentResponse < Response
      ENDPOINT_ID = "user-agent-info"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class UserRisk < Response
      ENDPOINT_ID = "user-risk"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class AsnInfoFullResponse < Response
      ENDPOINT_ID = "asn-info-full"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class AsnReceivingFromResponse < Response
      ENDPOINT_ID = "asn-info-receiving-from"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class AsnTransitToResponse < Response
      ENDPOINT_ID = "asn-info-transit-to"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class AsnRankListResponse < Response
      ENDPOINT_ID = "asn-rank-list"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class PrefixesListResponse < Response
      ENDPOINT_ID = "prefixes-list"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class AddressSpaceStatsIpv4Response < Response
      ENDPOINT_ID = "address-space-stats-ipv4"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class NetworkByCidrResponse < Response
      ENDPOINT_ID = "network-by-cidr"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class TorExitNodesResponse < Response
      ENDPOINT_ID = "tor-exit-nodes-list"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class EmailVerificationResponse < Response
      ENDPOINT_ID = "email-verify"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class PhoneValidationResponse < Response
      ENDPOINT_ID = "phone-number-validate"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class ReverseGeocodeResponse < Response
      ENDPOINT_ID = "reverse-geocode"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    class ReverseGeocodeWithTimezoneResponse < Response
      ENDPOINT_ID = "reverse-geocode-with-timezone"
      def initialize(data = {}, endpoint_id = ENDPOINT_ID)
        super(data, Catalog.fields(endpoint_id))
      end
    end

    ENDPOINT_CLASS = {
      "asn-info" => AsnInfoResponse,
      "country-by-ip" => CountryByIpResponse,
      "country-info" => CountryInfo,
      "hazard-report" => HazardReport,
      "ip-geolocation" => IpGeolocationResponse,
      "ip-geolocation-full" => IpGeolocationFullResponse,
      "ip-geolocation-with-confidence" => IpGeolocationWithConfidenceAreaResponse,
      "network-by-ip" => NetworkByIpResponse,
      "timezone-by-ip" => TimezoneResponse,
      "timezone-info" => TimezoneResponse,
      "user-agent-info" => UserAgentResponse,
      "user-risk" => UserRisk,
      "asn-info-full" => AsnInfoFullResponse,
      "asn-info-receiving-from" => AsnReceivingFromResponse,
      "asn-info-transit-to" => AsnTransitToResponse,
      "asn-rank-list" => AsnRankListResponse,
      "prefixes-list" => PrefixesListResponse,
      "address-space-stats-ipv4" => AddressSpaceStatsIpv4Response,
      "network-by-cidr" => NetworkByCidrResponse,
      "tor-exit-nodes-list" => TorExitNodesResponse,
      "email-verify" => EmailVerificationResponse,
      "phone-number-validate" => PhoneValidationResponse,
      "phone-number-validate-by-ip" => PhoneValidationResponse,
      "reverse-geocode" => ReverseGeocodeResponse,
      "reverse-geocode-with-timezone" => ReverseGeocodeWithTimezoneResponse,
      "timezone-by-location" => TimezoneResponse,
    }.freeze

    def self.build(endpoint_id, data)
      klass = ENDPOINT_CLASS.fetch(endpoint_id) do
        raise ConfigurationError, "unknown endpoint #{endpoint_id}"
      end
      klass.new(data, endpoint_id)
    end
  end
end
