#!/usr/bin/env ruby
# BigDataCloud — IP Geolocation sample
# Run: BIGDATACLOUD_API_KEY=your-key ruby samples/ip_geolocation.rb

$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment
ip = BigDataCloud::EXAMPLE_IP

puts "=== IP Geolocation ==="
geo = client.ip_geolocation.get(ip: ip)
puts "IP:           #{geo.ip}"
puts "City:         #{geo.location.city}"
puts "Subdivision:  #{geo.location.principal_subdivision}"
puts "Country:      #{geo.country.name} (#{geo.country.iso_alpha2})"
puts "Organisation: #{geo.network.organisation}"
puts "BGP Prefix:   #{geo.network.bgp_prefix}"

puts "\n=== With confidence area ==="
area = client.ip_geolocation.get_with_confidence_area(ip: ip)
rings = BigDataCloud::ConfidenceArea.split_into_polygons(area.confidence_area)
puts "City:     #{area.location.city}"
puts "Polygons: #{rings.size}"

puts "\n=== Full geolocation and hazard report ==="
full = client.ip_geolocation.get_full(ip: ip)
puts "City:     #{full.location.city}"
puts "Anycast:  #{full.hazard_report.is_anycast.inspect}"
puts "Hosting:  #{full.hazard_report.hosting_likelihood.inspect}"

puts "\n=== Country by IP ==="
country = client.ip_geolocation.get_country_by_ip(ip: ip)
puts "#{country.country.name} (#{country.country.iso_alpha2})"

puts "\n=== Country info ==="
info = client.ip_geolocation.get_country_info("au")
puts "#{info.name} #{info.country_flag_emoji} #{info.currency.code}"

puts "\n=== Hazard report ==="
hazard = client.ip_geolocation.get_hazard_report(ip: ip)
puts "VPN:     #{hazard.is_known_as_vpn.inspect}"
puts "Anycast: #{hazard.is_anycast.inspect}"

puts "\n=== User risk ==="
risk = client.ip_geolocation.get_user_risk(ip: ip)
puts "#{risk.risk}: #{risk.description}"

puts "\n=== ASN info ==="
asn = client.ip_geolocation.get_asn_info(BigDataCloud::EXAMPLE_ASN)
puts "#{asn.asn} #{asn.organisation} rank #{asn.rank_text}"

puts "\n=== Network by IP ==="
network = client.ip_geolocation.get_network_by_ip(ip: ip)
puts "#{network.bgp_prefix} #{network.organisation}"

puts "\n=== Time zone by IANA id ==="
zone = client.ip_geolocation.get_timezone_by_iana_id(BigDataCloud::EXAMPLE_TIME_ZONE)
puts "#{zone.iana_time_id} #{zone.utc_offset} #{zone.local_time}"

puts "\n=== Time zone by IP ==="
by_ip = client.ip_geolocation.get_timezone_by_ip(ip: ip)
puts "#{by_ip.iana_time_id} #{by_ip.effective_time_zone_short}"

puts "\n=== User agent ==="
agent = client.ip_geolocation.parse_user_agent(
  "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"
)
puts "#{agent.device} / #{agent.os} / #{agent.family} #{agent.version_major}"
