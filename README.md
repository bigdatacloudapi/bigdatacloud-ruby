# BigDataCloud Ruby SDK

Official Ruby client for the [BigDataCloud](https://www.bigdatacloud.com) keyed APIs: IP Geolocation, Reverse Geocoding, Phone and Email Verification, and Network Engineering.

[![Gem Version](https://img.shields.io/gem/v/bigdatacloud)](https://rubygems.org/gems/bigdatacloud)
[![CI](https://github.com/bigdatacloudapi/bigdatacloud-ruby/actions/workflows/ci.yml/badge.svg)](https://github.com/bigdatacloudapi/bigdatacloud-ruby/actions/workflows/ci.yml)
[![Licence: MIT](https://img.shields.io/badge/Licence-MIT-yellow.svg)](LICENSE)
[![Ruby](https://img.shields.io/badge/Ruby-3.3%2B-red)](https://www.ruby-lang.org)

Zero runtime dependencies. The client uses the standard library (`net/http` and `json`) only.

## Get an API key

Create a key at [bigdatacloud.com/login](https://www.bigdatacloud.com/login). No credit card is required. The key is for server-side use.

## Install

Requires Ruby 3.3 or newer. Continuous integration covers Ruby 3.3, 3.4 and 4.0.

```bash
gem install bigdatacloud
```

## Quick start

```ruby
require "bigdatacloud"
client = BigDataCloud::Client.from_environment
geo = client.ip_geolocation.get(ip: "54.91.86.70")
puts "#{geo.country.name}, #{geo.location.city}"
```

The client reads the API key from the `BIGDATACLOUD_API_KEY` environment variable.

## Authentication

Set `BIGDATACLOUD_API_KEY` in the environment, or pass the key to `BigDataCloud::Client.new`. Every request sends it in the `x-bdc-key` header. The key is never placed in the query string, a log line or an exception message.

Do not put the key in browser or mobile code. The keyed API is server-side only. For browsers and apps, use the keyless client-side libraries listed on the [free API page](https://www.bigdatacloud.com/free-api) and the [SDK page](https://www.bigdatacloud.com/docs/sdks).

The default base URL is `https://api-bdc.net`. It must be https. http is allowed only for a loopback host (`localhost`, `127.0.0.1` or `[::1]`). The default timeout is 30 seconds and covers the whole attempt, including the response body. Idempotent GETs are tried at most three times (the first attempt plus up to two retries) on network errors and any HTTP 5xx. HTTP 429 and other 4xx responses are not retried. Pass `base_url:`, `timeout:` and `max_retries:` to the constructor to change them. One client keeps its HTTP connection open and runs one request at a time, so sharing it across threads is safe. Call `close` when you are finished with it.

## All endpoints

Ruby method names are snake_case. Call them on the group in the first column: `client.ip_geolocation`, `client.network_engineering`, `client.verification` or `client.reverse_geocoding`.

| Group | Method | Endpoint | Docs |
|---|---|---|---|
| ipGeolocation | `get_asn_info` | `/data/asn-info` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/asn-short-info-api) |
| ipGeolocation | `get_country_by_ip` | `/data/country-by-ip` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/country-by-ip-address-api) |
| ipGeolocation | `get_country_info` | `/data/country-info` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/country-info-api) |
| ipGeolocation | `get_hazard_report` | `/data/hazard-report` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/hazard-report-api) |
| ipGeolocation | `get` | `/data/ip-geolocation` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/ip-address-geolocation-api) |
| ipGeolocation | `get_full` | `/data/ip-geolocation-full` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/ip-address-geolocation-with-confidence-area-and-hazard-report-api) |
| ipGeolocation | `get_with_confidence_area` | `/data/ip-geolocation-with-confidence` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/ip-address-geolocation-with-confidence-area-api) |
| ipGeolocation | `get_network_by_ip` | `/data/network-by-ip` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/network-by-ip-address-api) |
| ipGeolocation | `get_timezone_by_ip` | `/data/timezone-by-ip` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/timezone-by-ip-address-api) |
| ipGeolocation | `get_timezone_by_iana_id` | `/data/timezone-info` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/timezone-info-api) |
| ipGeolocation | `parse_user_agent` | `/data/user-agent-info` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/user-agent-parser-api) |
| ipGeolocation | `get_user_risk` | `/data/user-risk` | [docs](https://www.bigdatacloud.com/docs/ip-geolocation/user-risk-api) |
| networkEngineering | `get_asn_info_full` | `/data/asn-info-full` | [docs](https://www.bigdatacloud.com/docs/network-engineering/asn-info-extended-api) |
| networkEngineering | `get_receiving_from` | `/data/asn-info-receiving-from` | [docs](https://www.bigdatacloud.com/docs/network-engineering/asn-info-receiving-from) |
| networkEngineering | `get_transit_to` | `/data/asn-info-transit-to` | [docs](https://www.bigdatacloud.com/docs/network-engineering/asn-info-transit-to) |
| networkEngineering | `get_asn_rank_list` | `/data/asn-rank-list` | [docs](https://www.bigdatacloud.com/docs/network-engineering/asn-rank-list) |
| networkEngineering | `get_bgp_prefixes` | `/data/prefixes-list` | [docs](https://www.bigdatacloud.com/docs/network-engineering/bgp-active-prefixes-api) |
| networkEngineering | `get_address_space_stats_ipv4` | `/data/address-space-stats-ipv4` | [docs](https://www.bigdatacloud.com/docs/network-engineering/ipv4-address-space-monitoring-api) |
| networkEngineering | `get_networks_by_cidr` | `/data/network-by-cidr` | [docs](https://www.bigdatacloud.com/docs/network-engineering/networks-by-cidr-api) |
| networkEngineering | `get_tor_exit_nodes` | `/data/tor-exit-nodes-list` | [docs](https://www.bigdatacloud.com/docs/network-engineering/tor-exit-nodes-geolocated-api) |
| verification | `verify_email` | `/data/email-verify` | [docs](https://www.bigdatacloud.com/docs/phone-email-verification/email-verify-api) |
| verification | `validate_phone` | `/data/phone-number-validate` | [docs](https://www.bigdatacloud.com/docs/phone-email-verification/phone-number-validation-api) |
| verification | `validate_phone_by_ip` | `/data/phone-number-validate-by-ip` | [docs](https://www.bigdatacloud.com/docs/phone-email-verification/phone-number-validation-by-ip-address-api) |
| reverseGeocoding | `reverse_geocode` | `/data/reverse-geocode` | [docs](https://www.bigdatacloud.com/docs/reverse-geocoding/reverse-geocode-to-city-api) |
| reverseGeocoding | `reverse_geocode_with_timezone` | `/data/reverse-geocode-with-timezone` | [docs](https://www.bigdatacloud.com/docs/reverse-geocoding/reverse-geocode-with-timezone) |
| reverseGeocoding | `get_timezone_by_location` | `/data/timezone-by-location` | [docs](https://www.bigdatacloud.com/docs/reverse-geocoding/timezone-by-location-api) |

Optional parameters are omitted unless you set them. The server then applies its own defaults. `get_receiving_from` and `get_transit_to` are the exception: `batch_size` defaults to 10 and `offset` defaults to 0, and both are always sent. Omit `ip` on an IP endpoint to geolocate the caller.

## Common recipes

Confidence areas can contain several polygons in one flat list. Split the list before drawing it.

```ruby
geo = client.ip_geolocation.get_with_confidence_area(ip: "54.91.86.70")
rings = BigDataCloud::ConfidenceArea.split_into_polygons(geo.confidence_area)
rings.each_with_index { |ring, index| puts "Ring #{index + 1}: #{ring.size} points" }
```

Page through a list endpoint with `batch_size` and `offset`.

```ruby
page = client.network_engineering.get_receiving_from("AS14618", batch_size: 10, offset: 0)
Array(page.receiving_from).each { |peer| puts "#{peer.asn} #{peer.organisation}" }
```

Read a hazard report. Boolean fields are `nil` when the server omits them. `is_anycast` is one of those fields.

```ruby
hazard = client.ip_geolocation.get_hazard_report(ip: "54.91.86.70")
puts hazard.is_known_as_vpn
puts hazard.is_anycast
```

Reverse geocode a WGS 84 coordinate. Latitude must be between -90 and 90, and longitude between -180 and 180.

```ruby
place = client.reverse_geocoding.reverse_geocode(-34.93129, 138.59669)
puts "#{place.locality}, #{place.country_name}"
```

## Errors

| Kind | When |
|---|---|
| `Configuration` | The API key is missing, or an argument fails a client-side check |
| `InvalidKey` | HTTP 403 and the description is "access denied or your quota limit has been exceeded" |
| `QuotaExceeded` | HTTP 403 and the description contains both "monthly" and "reached" |
| `AccessDenied` | Any other HTTP 403 |
| `NotFound` | HTTP 404 |
| `InvalidRequest` | HTTP 400, 401, 405, 429 and any other 4xx except 403 and 404, including an IP address the server rejects |
| `Server` | Any HTTP 5xx after retries; an unexpected redirect (HTTP 3xx), which is not retried and does not forward the API key; or a 2xx body that is empty, not JSON, or not a JSON object |
| `Network` | The connection failed, or the whole attempt timed out |

```ruby
begin
  geo = client.ip_geolocation.get(ip: "54.91.86.70")
rescue BigDataCloud::Error => e
  puts "#{e.kind} #{e.status_code}: #{e.description}"
end
```

`e.path` is the request path and `e.response_body` is the raw body. Neither includes the API key.

## Raw and extra fields

Every response keeps the parsed JSON on `raw`. Documented fields are also available as snake_case methods. A field this version does not model yet is left on `extra` for the object it appeared in, including nested objects.

```ruby
geo = client.ip_geolocation.get(ip: "54.91.86.70")
geo.raw["zzUnknownFutureField"]
geo.extra["zzUnknownFutureField"]
geo.country.extra["someFutureField"]
```

## Versioning and changelog

This repository is version 2.0.0. The badge above shows the latest version published to RubyGems, which can lag this repository until a release is approved. Versions follow [semantic versioning](https://semver.org/). See [CHANGELOG.md](CHANGELOG.md).

`get_asn_info_extended` is a deprecated alias of `get_asn_info_full`. On `get_bgp_prefixes`, the `ipv4:` keyword is a deprecated alias of `isv4:`.

## Support and licence

Questions: [support@bigdatacloud.com](mailto:support@bigdatacloud.com).

API documentation: [bigdatacloud.com/docs](https://www.bigdatacloud.com/docs).

MIT licence. See [LICENSE](LICENSE).

## Contributing

```bash
bundle install
ruby -c lib/bigdatacloud.rb
gem build bigdatacloud.gemspec
bundle exec ruby -Ilib spec/sdk_spec.rb
python3 scripts/sdk_coverage_check.py --manifest endpoints.json --src lib --docs README.md --docs samples --docs spec --docs CHANGELOG.md
```

Live tests call the API and are skipped unless `BIGDATACLOUD_API_KEY` is set. Publishing is a separate workflow that runs only when a `v*` tag is pushed, and only after the GitHub `release` environment is approved. Do not publish from a local checkout.
