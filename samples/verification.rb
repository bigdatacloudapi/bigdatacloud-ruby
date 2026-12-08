#!/usr/bin/env ruby
# BigDataCloud — Phone and email verification sample
# Run: BIGDATACLOUD_API_KEY=your-key ruby samples/verification.rb

$LOAD_PATH.unshift File.join(__dir__, "../lib")
require "bigdatacloud"

client = BigDataCloud::Client.from_environment
api = client.verification

puts "=== Phone validation ==="
phone = api.validate_phone(BigDataCloud::EXAMPLE_PHONE, BigDataCloud::EXAMPLE_PHONE_COUNTRY)
puts "Valid:   #{phone.is_valid}"
puts "E.164:   #{phone.e164_format}"
puts "Type:    #{phone.line_type}"
puts "Country: #{phone.country&.name}"

puts "\n=== Phone validation by IP ==="
by_ip = api.validate_phone_by_ip(BigDataCloud::EXAMPLE_PHONE_NATIONAL, ip: BigDataCloud::EXAMPLE_IP)
puts "Valid:   #{by_ip.is_valid}"
puts "E.164:   #{by_ip.e164_format}"
puts "Country: #{by_ip.country&.name}"

puts "\n=== Email verification ==="
email = api.verify_email(BigDataCloud::EXAMPLE_EMAIL)
puts "Input:      #{email.input_data}"
puts "Valid:      #{email.is_valid}"
puts "Syntax:     #{email.is_syntax_valid}"
puts "Mail server: #{email.is_mail_server_defined}"
puts "Disposable: #{email.is_disposable}"
