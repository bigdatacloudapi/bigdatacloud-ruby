# frozen_string_literal: true

module BigDataCloud
  module Api
    # Reverse geocoding package. Three keyed endpoints.
    class ReverseGeocoding
      include Request
      include SafeInspect

      def initialize(http)
        @http = http
      end

      # Locality for a WGS 84 coordinate.
      def reverse_geocode(latitude, longitude, locality_language: nil)
        fetch(
          "reverse-geocode",
          "latitude" => Params.latitude!(latitude),
          "longitude" => Params.longitude!(longitude),
          "localityLanguage" => locality_language
        )
      end

      # Locality and time zone for a WGS 84 coordinate.
      def reverse_geocode_with_timezone(latitude, longitude, locality_language: nil)
        fetch(
          "reverse-geocode-with-timezone",
          "latitude" => Params.latitude!(latitude),
          "longitude" => Params.longitude!(longitude),
          "localityLanguage" => locality_language
        )
      end

      # Time zone for a WGS 84 coordinate.
      def get_timezone_by_location(latitude, longitude, utc_reference: nil)
        fetch(
          "timezone-by-location",
          "latitude" => Params.latitude!(latitude),
          "longitude" => Params.longitude!(longitude),
          "utcReference" => Params.integer!(utc_reference, "utcReference")
        )
      end
    end
  end
end
