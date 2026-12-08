#!/usr/bin/env ruby
# BigDataCloud — Network Engineering sample
# Run: BIGDATACLOUD_API_KEY=your-key ruby samples/network_engineering.rb

$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment
api = client.network_engineering
asn_id = BigDataCloud::EXAMPLE_ASN

puts "=== ASN info (full) ==="
asn = api.get_asn_info_full(asn_id)
puts "#{asn.asn} #{asn.organisation}"
puts "Receiving: #{asn.total_receiving_from}  Transit: #{asn.total_transit_to}"

puts "\n=== Receiving from (page 1) ==="
receiving = api.get_receiving_from(asn_id, batch_size: 10, offset: 0)
Array(receiving.receiving_from).first(3).each { |peer| puts "  #{peer.asn} #{peer.organisation}" }

puts "\n=== Transit to (page 1) ==="
transit = api.get_transit_to(asn_id, batch_size: 10, offset: 0)
Array(transit.transit_to).first(3).each { |peer| puts "  #{peer.asn} #{peer.organisation}" }

puts "\n=== BGP prefixes ==="
prefixes = api.get_bgp_prefixes(asn_id, isv4: true, batch_size: 5, offset: 0)
puts "Total: #{prefixes.total}"
Array(prefixes.prefixes).each { |prefix| puts "  #{prefix.bgp_prefix}" }

puts "\n=== ASN rank list ==="
ranks = api.get_asn_rank_list(batch_size: 5, offset: 0)
Array(ranks.asns).each { |entry| puts "  #{entry.rank} #{entry.asn} #{entry.organisation}" }

puts "\n=== IPv4 address space ==="
stats = api.get_address_space_stats_ipv4
puts "Announced: #{stats.total_announced} / #{stats.total_addresses}"

puts "\n=== Networks by CIDR ==="
networks = api.get_networks_by_cidr(BigDataCloud::EXAMPLE_CIDR, depth_limit: 1)
puts "#{networks.cidr} parent #{networks.parent}"
puts "Network organisation: #{networks.network&.organisation}"

puts "\n=== Tor exit nodes ==="
exits = api.get_tor_exit_nodes(batch_size: 5, offset: 0)
puts "Total: #{exits.total}"
Array(exits.nodes).each { |node| puts "  #{node.ip} #{node.country_code}" }
