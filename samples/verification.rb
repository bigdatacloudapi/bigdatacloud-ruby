#!/usr/bin/env ruby
# BigDataCloud — Phone & Email Verification Sample
$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment

puts "=== Phone Validation ==="
phone = client.verification.validate_phone("+61412345678", "AU")
puts "Valid:         #{phone.is_valid}"
puts "E.164:         #{phone.e164_format}"
puts "International: #{phone.international_format}"
puts "National:      #{phone.national_format}"
puts "Line Type:     #{phone.line_type}"
puts "Country:       #{phone.country.name} (#{phone.country.iso_alpha2})"

puts "\n=== Phone Validation (invalid number) ==="
invalid = client.verification.validate_phone("+61199999999", "AU")
puts "Valid:     #{invalid.is_valid}"
puts "E.164:     #{invalid.e164_format}"
puts "Line Type: #{invalid.line_type}"

puts "\n=== Phone Validation by IP ==="
by_ip = client.verification.validate_phone_by_ip("+442012345678", "8.8.8.8")
puts "Valid:     #{by_ip.is_valid}"
puts "E.164:     #{by_ip.e164_format}"
puts "Line Type: #{by_ip.line_type}"
puts "Country:   #{by_ip.country.name}"

puts "\n=== Email Verification ==="
email = client.verification.verify_email("user@bigdatacloud.com")
puts "Input:          #{email.input_data}"
puts "Valid:          #{email.is_valid}"
puts "Syntax Valid:   #{email.is_syntax_valid}"
puts "Mail Server:    #{email.is_mail_server_defined}"
puts "Spammer Domain: #{email.is_known_spammer_domain}"
puts "Disposable:     #{email.is_disposable}"

puts "\n=== Email Verification (disposable) ==="
disp = client.verification.verify_email("test@mailinator.com")
puts "Valid:      #{disp.is_valid}"
puts "Disposable: #{disp.is_disposable}"
