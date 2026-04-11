module BigDataCloud
  module Models
    class AsnInfoResponse < Base
      attr_accessor :asn, :asn_numeric, :organisation, :name, :registry,
                    :registered_country, :rank, :rank_text,
                    :total_ipv4_addresses, :total_ipv4_prefixes, :total_ipv6_prefixes
    end

    class AsnPeer < Base
      attr_accessor :asn, :asn_numeric, :organisation, :registered_country,
                    :rank, :rank_text
    end

    class AsnInfoFullResponse < Base
      attr_accessor :asn, :asn_numeric, :organisation, :name, :registry,
                    :registered_country, :rank, :rank_text,
                    :total_ipv4_addresses, :total_ipv4_prefixes, :total_ipv6_prefixes,
                    :total_receiving_from, :total_transit_to
      attr_model_array :receiving_from,  AsnPeer
      attr_model_array :transit_to,      AsnPeer
      attr_model_array :confidence_area, GeoPoint
    end

    class NetworkByIpResponse < Base
      attr_accessor :ip, :registry, :registry_status, :registered_country,
                    :registered_country_name, :organisation, :is_reachable_globally,
                    :is_bogon, :bgp_prefix, :bgp_prefix_network_address,
                    :bgp_prefix_last_address, :total_addresses
      attr_model_array :carriers, Carrier
    end

    class BgpPrefix < Base
      attr_accessor :bgp_prefix, :bgp_prefix_network_address, :bgp_prefix_last_address,
                    :total_addresses, :allocation_date, :is_bogon
    end

    class PrefixesListResponse < Base
      attr_accessor :asn, :total
      attr_model_array :prefixes, BgpPrefix
    end

    class NetworkByCidrResponse < Base
      attr_accessor :cidr, :parent
      attr_model :network, Network
    end

    class AsnRankEntry < Base
      attr_accessor :asn, :asn_numeric, :organisation, :registered_country,
                    :rank, :rank_text, :total_ipv4_addresses
    end

    class AsnRankListResponse < Base
      attr_accessor :total
      attr_model_array :asns, AsnRankEntry
    end

    class TorExitNode < Base
      attr_accessor :ip, :country_code, :country_name, :asn, :organisation
    end

    class TorExitNodesResponse < Base
      attr_accessor :total
      attr_model_array :nodes, TorExitNode
    end
  end
end
