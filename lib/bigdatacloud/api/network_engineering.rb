# frozen_string_literal: true

module BigDataCloud
  module Api
    # Network Engineering package. Eight keyed endpoints.
    class NetworkEngineering
      include Request
      include SafeInspect

      PEER_BATCH_MAX = 50
      LIST_BATCH_MAX = 1000
      SUBNET_BATCH_MAX = 20
      PEERS_CAP_MAX = 50

      def initialize(http)
        @http = http
      end

      # Full ASN record, including peer and transit summaries.
      def get_asn_info_full(asn, locality_language: nil, peers_cap: nil)
        fetch(
          "asn-info-full",
          "asn" => Params.required!(asn, "asn"),
          "localityLanguage" => locality_language,
          "peersCap" => Params.integer!(peers_cap, "peersCap", min: 0, max: PEERS_CAP_MAX)
        )
      end

      # @deprecated Use {#get_asn_info_full}. The extended name remains as an alias.
      def get_asn_info_extended(asn, locality_language: nil, peers_cap: nil)
        warn(
          "BigDataCloud::Api::NetworkEngineering#get_asn_info_extended is deprecated; use #get_asn_info_full.",
          category: :deprecated
        )
        get_asn_info_full(asn, locality_language: locality_language, peers_cap: peers_cap)
      end

      # ASNs this network receives from. +batch_size+ defaults to 10 and +offset+ to 0.
      def get_receiving_from(asn, batch_size: 10, offset: 0, locality_language: nil)
        batch_size = 10 if batch_size.nil?
        offset = 0 if offset.nil?
        fetch(
          "asn-info-receiving-from",
          "asn" => Params.required!(asn, "asn"),
          "batchSize" => Params.integer!(batch_size, "batchSize", min: 0, max: PEER_BATCH_MAX),
          "offset" => Params.integer!(offset, "offset", min: 0),
          "localityLanguage" => locality_language
        )
      end

      # ASNs this network provides transit to. +batch_size+ defaults to 10 and +offset+ to 0.
      def get_transit_to(asn, batch_size: 10, offset: 0, locality_language: nil)
        batch_size = 10 if batch_size.nil?
        offset = 0 if offset.nil?
        fetch(
          "asn-info-transit-to",
          "asn" => Params.required!(asn, "asn"),
          "batchSize" => Params.integer!(batch_size, "batchSize", min: 0, max: PEER_BATCH_MAX),
          "offset" => Params.integer!(offset, "offset", min: 0),
          "localityLanguage" => locality_language
        )
      end

      # Ranked ASN list. Paging parameters are omitted unless the caller sets them.
      def get_asn_rank_list(batch_size: nil, offset: nil, sort: nil, order: nil, locality_language: nil)
        fetch(
          "asn-rank-list",
          "batchSize" => Params.integer!(batch_size, "batchSize", min: 0, max: LIST_BATCH_MAX),
          "offset" => Params.integer!(offset, "offset", min: 0),
          "sort" => Params.one_of!(sort, "sort", %w[rank asn asnNumeric organisation countryCode]),
          "order" => Params.one_of!(order, "order", %w[asc desc]),
          "localityLanguage" => locality_language
        )
      end

      # Active BGP prefixes. +asn+ is optional.
      # The +ipv4:+ keyword is a deprecated alias of +isv4:+.
      def get_bgp_prefixes(asn = nil, isv4: nil, ipv4: nil, bogons_only: nil, batch_size: nil,
                           offset: nil, sort: nil, order: nil, locality_language: nil)
        unless ipv4.nil?
          warn(
            "BigDataCloud::Api::NetworkEngineering#get_bgp_prefixes keyword ipv4: is deprecated; use isv4:.",
            category: :deprecated
          )
          isv4 = ipv4 if isv4.nil?
        end

        fetch(
          "prefixes-list",
          "asn" => asn.nil? ? nil : Params.required!(asn, "asn"),
          "isv4" => Params.boolean!(isv4, "isv4"),
          "bogonsOnly" => Params.boolean!(bogons_only, "bogonsOnly"),
          "batchSize" => Params.integer!(batch_size, "batchSize", min: 0, max: LIST_BATCH_MAX),
          "offset" => Params.integer!(offset, "offset", min: 0),
          "sort" => Params.one_of!(
            sort, "sort",
            %w[bgpPrefix bgpPrefixNetworkAddress bgpPrefixLastAddress registryStatus isBogon isAnnounced carriers]
          ),
          "order" => Params.one_of!(order, "order", %w[asc desc]),
          "localityLanguage" => locality_language
        )
      end

      # IPv4 address-space announcement statistics. This endpoint takes no parameters.
      def get_address_space_stats_ipv4
        fetch("address-space-stats-ipv4", {})
      end

      # Networks announced inside a CIDR such as "8.0.0.0/8".
      def get_networks_by_cidr(cidr, depth_limit: nil, locality_language: nil,
                               subnets_batch_size: nil, subnets_offset: nil)
        fetch(
          "network-by-cidr",
          "cidr" => Params.required!(cidr, "cidr"),
          "depthLimit" => Params.integer!(depth_limit, "depthLimit", min: 1),
          "localityLanguage" => locality_language,
          "subnetsBatchSize" => Params.integer!(subnets_batch_size, "subnetsBatchSize", min: 0, max: SUBNET_BATCH_MAX),
          "subnetsOffset" => Params.integer!(subnets_offset, "subnetsOffset", min: 0)
        )
      end

      # Geolocated Tor exit nodes. Paging parameters are omitted unless set.
      def get_tor_exit_nodes(batch_size: nil, offset: nil, sort: nil, order: nil, locality_language: nil)
        fetch(
          "tor-exit-nodes-list",
          "batchSize" => Params.integer!(batch_size, "batchSize", min: 0, max: LIST_BATCH_MAX),
          "offset" => Params.integer!(offset, "offset", min: 0),
          "sort" => Params.one_of!(sort, "sort", %w[ip countryCode countryName carriers]),
          "order" => Params.one_of!(order, "order", %w[asc desc]),
          "localityLanguage" => locality_language
        )
      end
    end
  end
end
