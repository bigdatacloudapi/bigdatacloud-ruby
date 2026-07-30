# frozen_string_literal: true

# Test suite for the BigDataCloud Ruby SDK.
#
# Mirrors the canonical suite in bigdatacloud-dotnet:
#   - construction / validation
#   - REST error handling (status, body, api_description)
#   - confidence-area multi-polygon splitting
#   - transport metadata (User-Agent)
#   - API key never leaked into errors
#
# Run:  ruby -Ilib spec/sdk_spec.rb
# Live tests run only when BIGDATACLOUD_API_KEY is set.

require "minitest/autorun"
require "webrick"
require "bigdatacloud"

class SdkTest < Minitest::Test
  # ── Helpers ────────────────────────────────────────────────────────────────

  def point(lat, lng)
    p = BigDataCloud::Models::GeoPoint.new
    p.latitude = lat
    p.longitude = lng
    p
  end

  # Runs a block against a local stub server, returning the captured request.
  def with_stub_server(status, body)
    captured = {}
    server = WEBrick::HTTPServer.new(
      Port: 0,
      Logger: WEBrick::Log.new(File::NULL),
      AccessLog: []
    )
    server.mount_proc "/" do |req, res|
      captured[:user_agent] = req["User-Agent"]
      captured[:query] = req.query_string
      res.status = status
      res["Content-Type"] = "application/json"
      res.body = body
    end

    thread = Thread.new { server.start }
    sleep 0.1
    port = server.config[:Port]

    begin
      yield("http://127.0.0.1:#{port}/", captured)
    ensure
      server.shutdown
      thread.join(2)
    end
    captured
  end

  # ── Construction ───────────────────────────────────────────────────────────

  def test_empty_api_key_raises
    assert_raises(ArgumentError) { BigDataCloud::Client.new("") }
  end

  def test_whitespace_api_key_raises
    assert_raises(ArgumentError) { BigDataCloud::Client.new("   ") }
  end

  def test_valid_api_key_exposes_all_groups
    c = BigDataCloud::Client.new("test-key")
    refute_nil c.ip_geolocation
    refute_nil c.reverse_geocoding
    refute_nil c.verification
    refute_nil c.network_engineering
  end

  # ── Transport metadata ─────────────────────────────────────────────────────

  def test_user_agent_identifies_sdk_and_version
    ua = BigDataCloud::HttpClient::USER_AGENT
    assert ua.start_with?("bigdatacloud-ruby/"), "got #{ua}"
    assert_includes ua, BigDataCloud::VERSION
    assert_includes ua, "Ruby"
  end

  def test_version_is_semver
    assert_match(/\A\d+\.\d+\.\d+\z/, BigDataCloud::VERSION)
  end

  # ── Error handling ─────────────────────────────────────────────────────────

  def test_error_exposes_description_and_body
    body = '{"status":403,"description":"access denied or your quota limit has been exceeded"}'
    e = BigDataCloud::Error.new(
      "BigDataCloud API error 403 on 'ip-geolocation': access denied or your quota limit has been exceeded",
      status_code: 403,
      response_body: body,
      api_description: "access denied or your quota limit has been exceeded"
    )

    assert_equal 403, e.status_code
    refute_empty e.response_body
    assert_equal "access denied or your quota limit has been exceeded", e.api_description
    assert_includes e.message, "quota limit"
  end

  def test_error_defaults_api_description_to_nil
    e = BigDataCloud::Error.new("generic", status_code: 500, response_body: "<html>500</html>")
    assert_nil e.api_description
    assert_equal 500, e.status_code
  end

  # ── Confidence area ────────────────────────────────────────────────────────

  def test_split_into_polygons_empty_input
    assert_equal [], BigDataCloud::ConfidenceArea.split_into_polygons([])
    assert_equal [], BigDataCloud::ConfidenceArea.split_into_polygons(nil)
  end

  def test_split_into_polygons_multi_polygon
    pts = []
    3.times do |poly|
      base = poly * 10
      pts << point(base, 0) << point(base, 1) << point(base + 1, 1) << point(base, 0)
    end

    rings = BigDataCloud::ConfidenceArea.split_into_polygons(pts)
    assert_equal 3, rings.length
    rings.each { |r| assert_equal 4, r.length }
  end

  def test_trailing_unclosed_ring_is_not_dropped
    pts = [
      point(0, 0), point(0, 1), point(1, 1), point(0, 0), # closed
      point(5, 5), point(5, 6), point(6, 6)               # unclosed
    ]

    rings = BigDataCloud::ConfidenceArea.split_into_polygons(pts)
    assert_equal 2, rings.length, "trailing unclosed ring must not be silently dropped"
  end

  # ── Live integration ───────────────────────────────────────────────────────

  def live_key
    key = ENV["BIGDATACLOUD_API_KEY"]
    skip "Set BIGDATACLOUD_API_KEY to run live integration tests." if key.nil? || key.empty?
    key
  end

  def test_live_ip_geolocation_and_confidence_area
    c = BigDataCloud::Client.new(live_key)
    geo = c.ip_geolocation.get_full(ip: "1.1.1.1")
    assert_equal "1.1.1.1", geo.ip

    rings = BigDataCloud::ConfidenceArea.split_into_polygons(geo.confidence_area)
    assert rings.length >= 1

    rings.each do |ring|
      assert_in_delta ring.first.latitude, ring.last.latitude, 1e-5
      assert_in_delta ring.first.longitude, ring.last.longitude, 1e-5
    end
  end

  def test_live_invalid_key_surfaces_api_description
    live_key # ensures live tests are enabled

    error = assert_raises(BigDataCloud::Error) do
      BigDataCloud::Client.new("INVALID").ip_geolocation.get(ip: "1.1.1.1")
    end

    assert_equal 403, error.status_code
    refute_nil error.api_description
    refute_empty error.api_description
    refute_includes error.message, "INVALID"
  end
end
