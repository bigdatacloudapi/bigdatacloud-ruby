module BigDataCloud
  module Models
    class ReverseGeocodeResponse < Base
      attr_accessor :latitude, :longitude, :plus_code, :city, :postcode,
                    :principal_subdivision, :principal_subdivision_code,
                    :country_name, :country_code, :continent, :continent_code,
                    :is_european_union
      attr_model     :locality_info, LocalityInfo

      def locality_name=(val); @locality = val; end
      def locality; @locality; end
    end

    class ReverseGeocodeWithTimezoneResponse < Base
      attr_accessor :latitude, :longitude, :plus_code, :city, :postcode,
                    :principal_subdivision, :principal_subdivision_code,
                    :country_name, :country_code, :continent, :continent_code,
                    :is_european_union
      attr_model     :locality_info, LocalityInfo
      attr_model     :time_zone,     TimezoneResponse

      def locality_name=(val); @locality = val; end
      def locality; @locality; end
    end
  end
end
