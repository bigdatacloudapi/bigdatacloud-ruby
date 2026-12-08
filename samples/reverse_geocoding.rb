#!/usr/bin/env ruby
# BigDataCloud — Reverse Geocoding sample
# Run: BIGDATACLOUD_API_KEY=your-key ruby samples/reverse_geocoding.rb

$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment
api = client.reverse_geocoding
latitude = BigDataCloud::EXAMPLE_LATITUDE
longitude = BigDataCloud::EXAMPLE_LONGITUDE

puts "=== Reverse geocode ==="
place = api.reverse_geocode(latitude, longitude)
puts "Locality:    #{place.locality}"
puts "City:        #{place.city}"
puts "Subdivision: #{place.principal_subdivision}"
puts "Country:     #{place.country_name} (#{place.country_code})"

puts "\n=== Reverse geocode with time zone ==="
with_zone = api.reverse_geocode_with_timezone(latitude, longitude)
puts "Locality: #{with_zone.locality}"
puts "Zone:     #{with_zone.time_zone.iana_time_id} #{with_zone.time_zone.utc_offset}"

puts "\n=== Time zone by location ==="
zone = api.get_timezone_by_location(latitude, longitude)
puts "#{zone.iana_time_id} #{zone.effective_time_zone_full} #{zone.local_time}"
