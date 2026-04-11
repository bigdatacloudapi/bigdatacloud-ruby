#!/usr/bin/env ruby
# BigDataCloud — IP Geolocation Sample
# Run: BIGDATACLOUD_API_KEY=your-key ruby samples/ip_geolocation.rb

$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment

# 1. IP Geolocation
puts "=== IP Geolocation ==="
geo = client.ip_geolocation.get(ip: "1.1.1.1")
puts "IP:           #{geo.ip}"
puts "City:         #{geo.location.city}"
puts "Subdivision:  #{geo.location.principal_subdivision}"
puts "Country:      #{geo.country.name} (#{geo.country.iso_alpha2})"
puts "Organisation: #{geo.network.organisation}"
puts "BGP Prefix:   #{geo.network.bgp_prefix}"
puts "Last Updated: #{geo.last_updated}"

# 2. With Confidence Area
puts "\n=== IP Geolocation with Confidence Area ==="
geo_area = client.ip_geolocation.get_with_confidence_area(ip: "1.1.1.1")
puts "City:         #{geo_area.location.city}, #{geo_area.country.name}"
puts "Confidence:   #{geo_area.confidence}"
polygons = BigDataCloud::ConfidenceArea.split_into_polygons(geo_area.confidence_area)
puts "Total points: #{geo_area.confidence_area.size}"
puts "Polygons:     #{polygons.size}"
polygons.each_with_index { |ring, i| puts "  Ring #{i + 1}: #{ring.size} points" }

# 3. Full with Hazard Report
puts "\n=== Full Geolocation + Hazard Report ==="
full = client.ip_geolocation.get_full(ip: "185.220.101.1")
puts "IP:            #{full.ip}"
puts "City:          #{full.location.city}, #{full.country.name}"
puts "Threat:        #{full.security_threat}"
puts "Is Tor:        #{full.hazard_report.is_known_as_tor_server}"
puts "Hosting Score: #{full.hazard_report.hosting_likelihood}/10"

# 4. Country by IP
puts "\n=== Country by IP ==="
country = client.ip_geolocation.get_country_by_ip(ip: "8.8.8.8")
puts "Country:  #{country.name} (#{country.iso_alpha2})"
puts "Currency: #{country.currency.code} — #{country.currency.name}"
puts "Calling:  +#{country.calling_code}"

# 5. Country Info
puts "\n=== Country Info (AU) ==="
info = client.ip_geolocation.get_country_info("AU")
puts "Name:      #{info.name} (#{info.iso_alpha2})"
puts "Full name: #{info.iso_name_full}"
puts "Region:    #{info.un_region}"
puts "WB Income: #{info.wb_income_level.value}"
puts "Flag:      #{info.country_flag_emoji}"

# 6. All Countries
puts "\n=== All Countries (first 3) ==="
countries = client.ip_geolocation.get_all_countries
puts "Total: #{countries.size}"
countries.first(3).each { |c| puts "  #{c.iso_alpha2} — #{c.name} (#{c.currency.code})" }

# 7. Hazard Report
puts "\n=== Hazard Report ==="
hazard = client.ip_geolocation.get_hazard_report(ip: "185.220.101.1")
puts "Is Tor:        #{hazard.is_known_as_tor_server}"
puts "Is VPN:        #{hazard.is_known_as_vpn}"
puts "Hosting Score: #{hazard.hosting_likelihood}/10"
puts "Spamhaus DROP: #{hazard.is_spamhaus_drop}"

# 8. User Risk
puts "\n=== User Risk ==="
risk = client.ip_geolocation.get_user_risk(ip: "1.1.1.1")
puts "Risk:        #{risk.risk}"
puts "Description: #{risk.description}"

# 9. ASN Info (short)
puts "\n=== ASN Info (short) ==="
asn = client.ip_geolocation.get_asn_info("AS13335")
puts "ASN:          #{asn.asn} (#{asn.asn_numeric})"
puts "Organisation: #{asn.organisation}"
puts "Registry:     #{asn.registry}"
puts "IPv4 Addrs:   #{asn.total_ipv4_addresses.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse}"
puts "Rank:         #{asn.rank_text}"

# 10. Network by IP
puts "\n=== Network by IP ==="
net = client.ip_geolocation.get_network_by_ip("8.8.8.8")
puts "BGP Prefix:   #{net.bgp_prefix}"
puts "Organisation: #{net.organisation}"
puts "Registry:     #{net.registry}"
puts "Country:      #{net.registered_country_name}"
puts "Carriers:     #{net.carriers.size}"

# 11. Timezone by IANA ID
puts "\n=== Timezone by IANA ID ==="
tz = client.ip_geolocation.get_timezone_by_iana_id("Australia/Adelaide")
puts "IANA ID:    #{tz.iana_time_id}"
puts "Display:    #{tz.display_name}"
puts "UTC Offset: #{tz.utc_offset}"
puts "Local Time: #{tz.local_time}"

# 12. Timezone by IP
puts "\n=== Timezone by IP ==="
tz_ip = client.ip_geolocation.get_timezone_by_ip(ip: "203.10.76.1")
puts "IANA ID:    #{tz_ip.iana_time_id}"
puts "Offset:     #{tz_ip.utc_offset}"
puts "Local Time: #{tz_ip.local_time}"

# 13. User Agent
puts "\n=== User Agent ==="
ua = client.ip_geolocation.parse_user_agent(
  "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 Mobile/15E148 Safari/604.1"
)
puts "Device:  #{ua.device}"
puts "OS:      #{ua.os}"
puts "Browser: #{ua.user_agent}"
puts "Mobile:  #{ua.is_mobile}"
puts "Spider:  #{ua.is_spider}"
