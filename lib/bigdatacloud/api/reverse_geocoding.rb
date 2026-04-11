module BigDataCloud
  module Api
    # Reverse Geocoding package — 3 endpoints.
    class ReverseGeocoding
      def initialize(http)
        @http = http
      end

      # Converts GPS coordinates to city, locality, subdivision, and country.
      def reverse_geocode(latitude, longitude, locality_language: "en")
        Models::ReverseGeocodeResponse.new(
          @http.get("reverse-geocode", { latitude: latitude, longitude: longitude, localityLanguage: locality_language })
        )
      end

      # Converts GPS coordinates to locality and timezone in a single call.
      def reverse_geocode_with_timezone(latitude, longitude, locality_language: "en")
        Models::ReverseGeocodeWithTimezoneResponse.new(
          @http.get("reverse-geocode-with-timezone", { latitude: latitude, longitude: longitude, localityLanguage: locality_language })
        )
      end

      # Returns timezone information for GPS coordinates.
      def get_timezone_by_location(latitude, longitude)
        Models::TimezoneResponse.new(
          @http.get("timezone-by-location", { latitude: latitude, longitude: longitude })
        )
      end
    end
  end
end
