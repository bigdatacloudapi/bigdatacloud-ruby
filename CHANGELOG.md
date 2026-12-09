# Changelog

All notable changes to the `bigdatacloud` Ruby gem are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [2.0.0] - 2026-12-08

### Added

- `get_address_space_stats_ipv4` for `/data/address-space-stats-ipv4`.
- Optional parameters that the public API documents and this client previously omitted: `utc_reference`, `peers_cap`, `bogons_only`, `sort`, `order`, `depth_limit`, `subnets_batch_size` and `subnets_offset`.
- Nullable `is_anycast` on hazard reports. A missing value stays `nil`.
- `raw` and `extra` on every response object, including nested objects, so a field added by the API is readable before a gem release models it.
- Typed error kinds: `Configuration`, `InvalidKey`, `QuotaExceeded`, `AccessDenied`, `NotFound`, `InvalidRequest`, `Server` and `Network`.
- Retries for idempotent GETs on network errors and any HTTP 5xx, with exponential back-off and jitter. `max_retries` defaults to 2, so a call makes at most three attempts. HTTP 429 and other 4xx responses are not retried.
- Client-side checks for latitude, longitude, empty required strings, and `batch_size` / `peers_cap` / `subnets_batch_size` upper bounds.
- GitHub Actions CI for Ruby 3.3, 3.4 and 4.0, plus a release workflow that publishes only from the protected `release` environment.

### Changed

- The API key is sent in the `x-bdc-key` header. The minimum Ruby version is 3.3.
- `get_country_by_ip` returns the full country-by-IP response (`ip`, `country`, `last_updated` and the other documented fields) instead of the bare country object.
- Optional parameters are omitted unless the caller sets them. `locality_language` is no longer sent as `en` by default.
- The example phone number is `+61491570006` and the example country code is `au`. `EXAMPLE_PHONE_NATIONAL` keeps its name and holds that same international number for validation by IP.
- `get_receiving_from` and `get_transit_to` default `batch_size` to 10 and `offset` to 0. Other list endpoints no longer send a default page size.
- `get_bgp_prefixes` uses the wire parameter `isv4` and omits it unless set.
- `ip` is optional on every endpoint that accepts it, including `get_network_by_ip` and `validate_phone_by_ip`.
- Response models follow the public field list. Missing booleans and numbers stay `nil`.
- A missing or blank API key raises `BigDataCloud::ConfigurationError` (kind `Configuration`).

### Deprecated

- `NetworkEngineering#get_asn_info_extended` is an alias of `get_asn_info_full`.
- `get_bgp_prefixes` keyword `ipv4:` is an alias of `isv4:`.

### Breaking

- Removed `Client#request`. The gem covers exactly the 26 public endpoints.
- The model classes are removed (`Models::Base`, `GeoPoint`, `Location`, `Network`, `Carrier`, `Currency` and others).
- Missing array fields now return `nil` instead of `[]`.
- Argument checks now raise `ConfigurationError` instead of `ArgumentError`, and `ConfigurationError` is not an `ArgumentError`.
- `HttpClient::BASE_URL` and `TIMEOUT` are removed, and `HttpClient#get` now takes a `/data/` path.
- `Error#status_code` and `#response_body` now default to `nil` instead of `0` and `""`.

### Removed

- `get_all_countries`.
- Typed hazard fields that are not in the public API: `is_known_as_datacenter`, `is_known_as_bot` and `is_blacklisted_aa_tools`. If a response ever includes them, they remain available on `raw` and `extra`.

### Security

- The API key is no longer written into the request URL. Error messages and stored response bodies redact it.

### Fixed

- A GET is attempted at most three times. The transport no longer adds its own retry on top of `max_retries`.
- A client reuses one HTTP connection instead of opening a new one for every request.
- HTTP 403 follows the response description. A description that contains both "monthly" and "reached" is `QuotaExceeded`. The description "access denied or your quota limit has been exceeded" is `InvalidKey`. Every other 403 is `AccessDenied`.
- HTTP 401 is `InvalidRequest`.
- Surrounding whitespace on an API key is removed before the key is sent.
- IPv6 network address counts stay exact integers when they are larger than 64 bits.
- An interrupted request, or a client used after `fork`, cannot return another request's response.
- The timeout covers the whole attempt, including reading the response body.
- `inspect` and `pretty_print` omit the API key. Error text replaces the key with `[redacted]`.
- A success body that is empty, not JSON, or not a JSON object is a Server error. The message does not repeat the body.
- A decode failure does not keep the parser error as its cause, so the API key cannot leak through that exception.

## [1.0.1] - 2026-07-30

### Added

- `User-Agent` identifying `bigdatacloud-ruby` and the Ruby version.
- API error responses surface the server `description` on `BigDataCloud::Error`.

## [1.0.0] - 2026-04-11

### Added

- Initial release with IP Geolocation, Reverse Geocoding, Verification and Network Engineering clients.
- `BigDataCloud::ConfidenceArea.split_into_polygons` for multi-polygon confidence areas.
- `BigDataCloud::Client.from_environment` reading `BIGDATACLOUD_API_KEY`.
