module BigDataCloud
  module Api
    # Network Engineering package — 7 endpoints.
    class NetworkEngineering
      def initialize(http)
        @http = http
      end

      # Returns extended ASN info including peers, transit, prefix counts, and service area.
      def get_asn_info_full(asn, locality_language: "en")
        Models::AsnInfoFullResponse.new(
          @http.get("asn-info-full", { asn: asn, localityLanguage: locality_language })
        )
      end

      # Returns paginated upstream providers (ASNs this ASN receives traffic from).
      def get_receiving_from(asn, batch_size: 25, offset: 0, locality_language: "en")
        Models::AsnInfoFullResponse.new(
          @http.get("asn-info-receiving-from", { asn: asn, batchSize: batch_size, offset: offset, localityLanguage: locality_language })
        )
      end

      # Returns paginated downstream peers (ASNs this ASN provides transit to).
      def get_transit_to(asn, batch_size: 25, offset: 0, locality_language: "en")
        Models::AsnInfoFullResponse.new(
          @http.get("asn-info-transit-to", { asn: asn, batchSize: batch_size, offset: offset, localityLanguage: locality_language })
        )
      end

      # Returns paginated active BGP prefixes for an ASN. Set +ipv4: false+ for IPv6.
      def get_bgp_prefixes(asn, ipv4: true, batch_size: 25, offset: 0)
        Models::PrefixesListResponse.new(
          @http.get("prefixes-list", { asn: asn, isv4: ipv4 ? "true" : "false", batchSize: batch_size, offset: offset })
        )
      end

      # Returns all networks announced on BGP within a CIDR range.
      def get_networks_by_cidr(cidr, locality_language: "en")
        Models::NetworkByCidrResponse.new(
          @http.get("network-by-cidr", { cidr: cidr, localityLanguage: locality_language })
        )
      end

      # Returns a paginated ranked list of all ASNs by IPv4 address space.
      def get_asn_rank_list(batch_size: 15, offset: 0)
        Models::AsnRankListResponse.new(
          @http.get("asn-rank-list", { batchSize: batch_size, offset: offset })
        )
      end

      # Returns a paginated list of active Tor exit nodes.
      def get_tor_exit_nodes(batch_size: 25, offset: 0)
        Models::TorExitNodesResponse.new(
          @http.get("tor-exit-nodes-list", { batchSize: batch_size, offset: offset })
        )
      end
    end
  end
end
