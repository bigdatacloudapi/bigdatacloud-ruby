module BigDataCloud
  module Models
    class GeoPoint < Base
      attr_accessor :latitude, :longitude
    end

    class Currency < Base
      attr_accessor :numeric_code, :code, :name, :iso_name
    end

    class WBClassification < Base
      attr_accessor :id, :value
    end

    class CountryInfo < Base
      attr_accessor :iso_alpha2, :iso_alpha3, :m49_code, :name, :iso_name,
                    :iso_name_full, :un_region, :calling_code, :country_flag_emoji
      attr_model     :currency,        Currency
      attr_model     :wb_region,       WBClassification
      attr_model     :wb_income_level, WBClassification
    end

    class Location < Base
      attr_accessor :continent, :continent_code, :is_european_union, :city,
                    :postcode, :plus_code, :principal_subdivision,
                    :principal_subdivision_code, :country_name, :country_code

      def locality_name=(val); @locality = val; end
      def locality; @locality; end
    end

    class AdministrativeArea < Base
      attr_accessor :name, :description, :iso_name, :iso_code, :admin_level, :order
    end

    class LocalityInfo < Base
      attr_model_array :administrative, AdministrativeArea
      attr_model_array :informative,    AdministrativeArea
    end

    class Carrier < Base
      attr_accessor :asn, :asn_numeric, :organisation
    end

    class Network < Base
      attr_accessor :registry, :registry_status, :registered_country,
                    :registered_country_name, :organisation, :bgp_prefix,
                    :asn, :is_bogon
      attr_model_array :carriers, Carrier
    end

    class TimezoneResponse < Base
      attr_accessor :iana_time_id, :display_name, :utc_offset,
                    :utc_offset_seconds, :is_daylight_saving_time, :local_time
    end

    class UserRisk < Base
      attr_accessor :risk, :description
    end

    class HazardReport < Base
      attr_accessor :is_known_as_tor_server, :is_known_as_vpn, :is_known_as_proxy,
                    :is_known_as_datacenter, :is_known_as_bot, :is_spamhaus_drop,
                    :is_spamhaus_edrop, :is_spamhaus_asn_drop, :is_blacklisted_uceprotect,
                    :is_blacklisted_blocklist_de, :is_blacklisted_aa_tools,
                    :hosting_likelihood, :is_hosting_asn, :is_cellular, :security_threat
      attr_model :user_risk, UserRisk
    end
  end
end
