#!/usr/bin/env ruby
# BigDataCloud — Network Engineering Sample
$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment

puts "=== ASN Info Extended (AS13335) ==="
asn = client.network_engineering.get_asn_info_full("AS13335")
puts "ASN:              #{asn.asn}"
puts "Organisation:     #{asn.organisation}"
puts "Total Receiving:  #{asn.total_receiving_from}"
puts "Total Transit To: #{asn.total_transit_to}"
puts "IPv4 Addresses:   #{asn.total_ipv4_addresses}"
puts "Rank:             #{asn.rank_text}"
puts "Upstream providers (top 3):"
asn.receiving_from.first(3).each { |p| puts "  #{p.asn} — #{p.organisation} (#{p.registered_country})" }

puts "\n=== ASN Receiving From (page 1) ==="
rf = client.network_engineering.get_receiving_from("AS13335", batch_size: 5)
puts "Total: #{rf.total_receiving_from}"
rf.receiving_from.each { |p| puts "  #{p.asn} — #{p.organisation}" }

puts "\n=== ASN Transit To (page 1) ==="
tt = client.network_engineering.get_transit_to("AS13335", batch_size: 5)
puts "Total: #{tt.total_transit_to}"
tt.transit_to.each { |p| puts "  #{p.asn} — #{p.organisation}" }

puts "\n=== BGP Prefixes (AS13335, first 5) ==="
prefixes = client.network_engineering.get_bgp_prefixes("AS13335", ipv4: true, batch_size: 5)
puts "Total: #{prefixes.total}"
prefixes.prefixes.each { |p| puts "  #{p.bgp_prefix}  #{p.bgp_prefix_network_address} — #{p.bgp_prefix_last_address}" }

puts "\n=== Networks by CIDR ==="
net = client.network_engineering.get_networks_by_cidr("1.1.1.0/24")
puts "CIDR:         #{net.cidr}"
puts "Parent:       #{net.parent}"
puts "Organisation: #{net.network&.organisation}"
puts "Registry:     #{net.network&.registry}"
puts "Country:      #{net.network&.registered_country_name}"

puts "\n=== Top 5 ASNs by IPv4 Space ==="
ranks = client.network_engineering.get_asn_rank_list(batch_size: 5)
puts "Total ASNs: #{ranks.total}"
ranks.asns.each { |a| puts "  ##{a.rank} #{a.asn} — #{a.organisation} (#{a.registered_country}) — #{a.total_ipv4_addresses} IPs" }

puts "\n=== Tor Exit Nodes (first 5) ==="
tor = client.network_engineering.get_tor_exit_nodes(batch_size: 5)
puts "Total active nodes: #{tor.total}"
tor.nodes.each { |n| puts "  #{n.ip} — #{n.country_name} (#{n.country_code})" }
