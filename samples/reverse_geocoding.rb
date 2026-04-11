#!/usr/bin/env ruby
# BigDataCloud — Reverse Geocoding Sample
$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment

puts "=== Reverse Geocode ==="
r = client.reverse_geocoding.reverse_geocode(-33.8688, 151.2093)
puts "City:        #{r.city}"
puts "Subdivision: #{r.principal_subdivision} (#{r.principal_subdivision_code})"
puts "Country:     #{r.country_name} (#{r.country_code})"
puts "Postcode:    #{r.postcode}"
puts "Plus Code:   #{r.plus_code}"
puts "Administrative hierarchy:"
r.locality_info.administrative.each { |a| puts "  Level #{a.admin_level}: #{a.name} (#{a.iso_code})" }

puts "\n=== Reverse Geocode with Timezone ==="
rt = client.reverse_geocoding.reverse_geocode_with_timezone(35.6762, 139.6503)
puts "City:       #{rt.city}"
puts "Country:    #{rt.country_name}"
puts "Timezone:   #{rt.time_zone.iana_time_id}"
puts "UTC Offset: #{rt.time_zone.utc_offset}"
puts "DST:        #{rt.time_zone.is_daylight_saving_time}"
puts "Local Time: #{rt.time_zone.local_time}"

puts "\n=== Reverse Geocode in Japanese ==="
ja = client.reverse_geocoding.reverse_geocode(35.6762, 139.6503, locality_language: "ja")
puts "City:        #{ja.city}"
puts "Subdivision: #{ja.principal_subdivision}"
puts "Country:     #{ja.country_name}"

puts "\n=== Timezone by Location ==="
tz = client.reverse_geocoding.get_timezone_by_location(-33.8688, 151.2093)
puts "IANA ID:    #{tz.iana_time_id}"
puts "Display:    #{tz.display_name}"
puts "UTC Offset: #{tz.utc_offset}"
puts "Local Time: #{tz.local_time}"
