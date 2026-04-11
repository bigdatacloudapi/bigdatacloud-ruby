# Changelog

All notable changes to the `bigdatacloud` Ruby gem will be documented here.

This project follows [Semantic Versioning](https://semver.org/).

---

## [1.0.0] - 2026-04-11

### Initial Release
- Full typed client with 4 API groups: IP Geolocation, Reverse Geocoding, Verification, Network Engineering
- All 13 IP Geolocation endpoints covered
- All 3 Reverse Geocoding endpoints covered
- All 3 Verification endpoints covered (phone + email)
- All 7 Network Engineering endpoints covered
- `BigDataCloud::ConfidenceArea.split_into_polygons()` for multi-polygon confidence areas
- `BigDataCloud::Client.from_environment` factory reading `BIGDATACLOUD_API_KEY`
- `validate_phone` and `validate_phone_by_ip` require explicit country/IP — never silently uses server IP
- Ruby 3.0+ required; tested on Ruby 4.0
- Zero external dependencies — stdlib `net/http` + `json` only
- 4 sample scripts verified against live API
