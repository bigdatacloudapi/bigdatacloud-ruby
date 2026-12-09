# frozen_string_literal: true

# Mocked suite for the BigDataCloud Ruby SDK.
# Live examples run only when BIGDATACLOUD_API_KEY is set.
#
#   ruby -Ilib spec/sdk_spec.rb

require "json"
require "minitest/autorun"
require "pp"
require "socket"
require "timeout"
require "uri"
require "webrick"
require "bigdatacloud"

class SdkTest < Minitest::Test
  FIXTURES = File.expand_path("fixtures", __dir__)
  MANIFEST = File.expand_path("../endpoints.json", __dir__)
  KEY = "test-key-value"

  # id, full call (all documented params that the caller can set), minimal call,
  # query pairs expected on the full call, query keys that must be absent on the minimal call.
  CASES = [
    {
      id: "asn-info",
      full: ->(c) { c.ip_geolocation.get_asn_info(BigDataCloud::EXAMPLE_ASN, locality_language: "en") },
      minimal: ->(c) { c.ip_geolocation.get_asn_info(BigDataCloud::EXAMPLE_ASN) },
      query: { "asn" => BigDataCloud::EXAMPLE_ASN, "localityLanguage" => "en" },
      absent: %w[localityLanguage]
    },
    {
      id: "country-by-ip",
      full: ->(c) { c.ip_geolocation.get_country_by_ip(ip: BigDataCloud::EXAMPLE_IP, locality_language: "en") },
      minimal: ->(c) { c.ip_geolocation.get_country_by_ip },
      query: { "ip" => BigDataCloud::EXAMPLE_IP, "localityLanguage" => "en" },
      absent: %w[ip localityLanguage]
    },
    {
      id: "country-info",
      full: ->(c) { c.ip_geolocation.get_country_info("au", locality_language: "en") },
      minimal: ->(c) { c.ip_geolocation.get_country_info("au") },
      query: { "code" => "au", "localityLanguage" => "en" },
      absent: %w[localityLanguage]
    },
    {
      id: "hazard-report",
      full: ->(c) { c.ip_geolocation.get_hazard_report(ip: BigDataCloud::EXAMPLE_IP) },
      minimal: ->(c) { c.ip_geolocation.get_hazard_report },
      query: { "ip" => BigDataCloud::EXAMPLE_IP },
      absent: %w[ip]
    },
    {
      id: "ip-geolocation",
      full: ->(c) { c.ip_geolocation.get(ip: BigDataCloud::EXAMPLE_IP, locality_language: "en") },
      minimal: ->(c) { c.ip_geolocation.get },
      query: { "ip" => BigDataCloud::EXAMPLE_IP, "localityLanguage" => "en" },
      absent: %w[ip localityLanguage]
    },
    {
      id: "ip-geolocation-full",
      full: ->(c) { c.ip_geolocation.get_full(ip: BigDataCloud::EXAMPLE_IP, locality_language: "en") },
      minimal: ->(c) { c.ip_geolocation.get_full },
      query: { "ip" => BigDataCloud::EXAMPLE_IP, "localityLanguage" => "en" },
      absent: %w[ip localityLanguage]
    },
    {
      id: "ip-geolocation-with-confidence",
      full: ->(c) { c.ip_geolocation.get_with_confidence_area(ip: BigDataCloud::EXAMPLE_IP, locality_language: "en") },
      minimal: ->(c) { c.ip_geolocation.get_with_confidence_area },
      query: { "ip" => BigDataCloud::EXAMPLE_IP, "localityLanguage" => "en" },
      absent: %w[ip localityLanguage]
    },
    {
      id: "network-by-ip",
      full: ->(c) { c.ip_geolocation.get_network_by_ip(ip: BigDataCloud::EXAMPLE_IP, locality_language: "en") },
      minimal: ->(c) { c.ip_geolocation.get_network_by_ip },
      query: { "ip" => BigDataCloud::EXAMPLE_IP, "localityLanguage" => "en" },
      absent: %w[ip localityLanguage]
    },
    {
      id: "timezone-by-ip",
      full: ->(c) { c.ip_geolocation.get_timezone_by_ip(ip: BigDataCloud::EXAMPLE_IP, utc_reference: 0) },
      minimal: ->(c) { c.ip_geolocation.get_timezone_by_ip },
      query: { "ip" => BigDataCloud::EXAMPLE_IP, "utcReference" => "0" },
      absent: %w[ip utcReference]
    },
    {
      id: "timezone-info",
      full: ->(c) { c.ip_geolocation.get_timezone_by_iana_id(BigDataCloud::EXAMPLE_TIME_ZONE, utc_reference: 0) },
      minimal: ->(c) { c.ip_geolocation.get_timezone_by_iana_id(BigDataCloud::EXAMPLE_TIME_ZONE) },
      query: { "timeZoneId" => BigDataCloud::EXAMPLE_TIME_ZONE, "utcReference" => "0" },
      absent: %w[utcReference]
    },
    {
      id: "user-agent-info",
      full: ->(c) { c.ip_geolocation.parse_user_agent("Mozilla/5.0") },
      minimal: ->(c) { c.ip_geolocation.parse_user_agent("Mozilla/5.0") },
      query: { "userAgentRaw" => "Mozilla/5.0" },
      absent: []
    },
    {
      id: "user-risk",
      full: ->(c) { c.ip_geolocation.get_user_risk(ip: BigDataCloud::EXAMPLE_IP) },
      minimal: ->(c) { c.ip_geolocation.get_user_risk },
      query: { "ip" => BigDataCloud::EXAMPLE_IP },
      absent: %w[ip]
    },
    {
      id: "asn-info-full",
      full: ->(c) { c.network_engineering.get_asn_info_full(BigDataCloud::EXAMPLE_ASN, locality_language: "en", peers_cap: 50) },
      minimal: ->(c) { c.network_engineering.get_asn_info_full(BigDataCloud::EXAMPLE_ASN) },
      query: { "asn" => BigDataCloud::EXAMPLE_ASN, "localityLanguage" => "en", "peersCap" => "50" },
      absent: %w[localityLanguage peersCap]
    },
    {
      id: "asn-info-receiving-from",
      full: ->(c) { c.network_engineering.get_receiving_from(BigDataCloud::EXAMPLE_ASN, batch_size: 10, offset: 0, locality_language: "en") },
      minimal: ->(c) { c.network_engineering.get_receiving_from(BigDataCloud::EXAMPLE_ASN) },
      query: { "asn" => BigDataCloud::EXAMPLE_ASN, "batchSize" => "10", "offset" => "0", "localityLanguage" => "en" },
      absent: %w[localityLanguage],
      minimal_query: { "asn" => BigDataCloud::EXAMPLE_ASN, "batchSize" => "10", "offset" => "0" }
    },
    {
      id: "asn-info-transit-to",
      full: ->(c) { c.network_engineering.get_transit_to(BigDataCloud::EXAMPLE_ASN, batch_size: 10, offset: 0, locality_language: "en") },
      minimal: ->(c) { c.network_engineering.get_transit_to(BigDataCloud::EXAMPLE_ASN) },
      query: { "asn" => BigDataCloud::EXAMPLE_ASN, "batchSize" => "10", "offset" => "0", "localityLanguage" => "en" },
      absent: %w[localityLanguage],
      minimal_query: { "asn" => BigDataCloud::EXAMPLE_ASN, "batchSize" => "10", "offset" => "0" }
    },
    {
      id: "asn-rank-list",
      full: ->(c) { c.network_engineering.get_asn_rank_list(batch_size: 10, offset: 0, sort: "rank", order: "asc", locality_language: "en") },
      minimal: ->(c) { c.network_engineering.get_asn_rank_list },
      query: { "batchSize" => "10", "offset" => "0", "sort" => "rank", "order" => "asc", "localityLanguage" => "en" },
      absent: %w[batchSize offset sort order localityLanguage]
    },
    {
      id: "prefixes-list",
      full: ->(c) {
        c.network_engineering.get_bgp_prefixes(
          BigDataCloud::EXAMPLE_ASN,
          isv4: false,
          bogons_only: false,
          batch_size: 10,
          offset: 0,
          sort: "bgpPrefixNetworkAddress",
          order: "asc",
          locality_language: "en"
        )
      },
      minimal: ->(c) { c.network_engineering.get_bgp_prefixes },
      query: {
        "asn" => BigDataCloud::EXAMPLE_ASN,
        "isv4" => "false",
        "bogonsOnly" => "false",
        "batchSize" => "10",
        "offset" => "0",
        "sort" => "bgpPrefixNetworkAddress",
        "order" => "asc",
        "localityLanguage" => "en"
      },
      absent: %w[asn isv4 bogonsOnly batchSize offset sort order localityLanguage]
    },
    {
      id: "address-space-stats-ipv4",
      full: ->(c) { c.network_engineering.get_address_space_stats_ipv4 },
      minimal: ->(c) { c.network_engineering.get_address_space_stats_ipv4 },
      query: {},
      absent: []
    },
    {
      id: "network-by-cidr",
      full: ->(c) {
        c.network_engineering.get_networks_by_cidr(
          BigDataCloud::EXAMPLE_CIDR,
          depth_limit: 1,
          locality_language: "en",
          subnets_batch_size: 20,
          subnets_offset: 0
        )
      },
      minimal: ->(c) { c.network_engineering.get_networks_by_cidr(BigDataCloud::EXAMPLE_CIDR) },
      query: {
        "cidr" => BigDataCloud::EXAMPLE_CIDR,
        "depthLimit" => "1",
        "localityLanguage" => "en",
        "subnetsBatchSize" => "20",
        "subnetsOffset" => "0"
      },
      absent: %w[depthLimit localityLanguage subnetsBatchSize subnetsOffset]
    },
    {
      id: "tor-exit-nodes-list",
      full: ->(c) { c.network_engineering.get_tor_exit_nodes(batch_size: 10, offset: 0, sort: "ip", order: "asc", locality_language: "en") },
      minimal: ->(c) { c.network_engineering.get_tor_exit_nodes },
      query: { "batchSize" => "10", "offset" => "0", "sort" => "ip", "order" => "asc", "localityLanguage" => "en" },
      absent: %w[batchSize offset sort order localityLanguage]
    },
    {
      id: "email-verify",
      full: ->(c) { c.verification.verify_email(BigDataCloud::EXAMPLE_EMAIL) },
      minimal: ->(c) { c.verification.verify_email(BigDataCloud::EXAMPLE_EMAIL) },
      query: { "emailAddress" => BigDataCloud::EXAMPLE_EMAIL },
      absent: []
    },
    {
      id: "phone-number-validate",
      full: ->(c) { c.verification.validate_phone(BigDataCloud::EXAMPLE_PHONE, BigDataCloud::EXAMPLE_PHONE_COUNTRY, locality_language: "en") },
      minimal: ->(c) { c.verification.validate_phone(BigDataCloud::EXAMPLE_PHONE, BigDataCloud::EXAMPLE_PHONE_COUNTRY) },
      query: { "number" => BigDataCloud::EXAMPLE_PHONE, "countryCode" => BigDataCloud::EXAMPLE_PHONE_COUNTRY, "localityLanguage" => "en" },
      absent: %w[localityLanguage]
    },
    {
      id: "phone-number-validate-by-ip",
      full: ->(c) { c.verification.validate_phone_by_ip(BigDataCloud::EXAMPLE_PHONE_NATIONAL, ip: BigDataCloud::EXAMPLE_IP, locality_language: "en") },
      minimal: ->(c) { c.verification.validate_phone_by_ip(BigDataCloud::EXAMPLE_PHONE_NATIONAL) },
      query: { "number" => BigDataCloud::EXAMPLE_PHONE_NATIONAL, "ip" => BigDataCloud::EXAMPLE_IP, "localityLanguage" => "en" },
      absent: %w[ip localityLanguage]
    },
    {
      id: "reverse-geocode",
      full: ->(c) { c.reverse_geocoding.reverse_geocode(BigDataCloud::EXAMPLE_LATITUDE, BigDataCloud::EXAMPLE_LONGITUDE, locality_language: "en") },
      minimal: ->(c) { c.reverse_geocoding.reverse_geocode(BigDataCloud::EXAMPLE_LATITUDE, BigDataCloud::EXAMPLE_LONGITUDE) },
      query: { "latitude" => BigDataCloud::EXAMPLE_LATITUDE.to_s, "longitude" => BigDataCloud::EXAMPLE_LONGITUDE.to_s, "localityLanguage" => "en" },
      absent: %w[localityLanguage]
    },
    {
      id: "reverse-geocode-with-timezone",
      full: ->(c) { c.reverse_geocoding.reverse_geocode_with_timezone(BigDataCloud::EXAMPLE_LATITUDE, BigDataCloud::EXAMPLE_LONGITUDE, locality_language: "en") },
      minimal: ->(c) { c.reverse_geocoding.reverse_geocode_with_timezone(BigDataCloud::EXAMPLE_LATITUDE, BigDataCloud::EXAMPLE_LONGITUDE) },
      query: { "latitude" => BigDataCloud::EXAMPLE_LATITUDE.to_s, "longitude" => BigDataCloud::EXAMPLE_LONGITUDE.to_s, "localityLanguage" => "en" },
      absent: %w[localityLanguage]
    },
    {
      id: "timezone-by-location",
      full: ->(c) { c.reverse_geocoding.get_timezone_by_location(BigDataCloud::EXAMPLE_LATITUDE, BigDataCloud::EXAMPLE_LONGITUDE, utc_reference: 0) },
      minimal: ->(c) { c.reverse_geocoding.get_timezone_by_location(BigDataCloud::EXAMPLE_LATITUDE, BigDataCloud::EXAMPLE_LONGITUDE) },
      query: { "latitude" => BigDataCloud::EXAMPLE_LATITUDE.to_s, "longitude" => BigDataCloud::EXAMPLE_LONGITUDE.to_s, "utcReference" => "0" },
      absent: %w[utcReference]
    }
  ].freeze

  def test_case_list_matches_the_manifest
    manifest = JSON.parse(File.read(MANIFEST))
    expected = manifest["restEndpoints"].map { |endpoint| endpoint["id"] }
    assert_equal expected.sort, CASES.map { |entry| entry[:id] }.sort
    assert_equal 26, CASES.length
  end

  def test_every_endpoint_sends_header_auth_and_decodes_the_fixture
    CASES.each do |entry|
      body = File.read(File.join(FIXTURES, "#{entry[:id]}.json"))
      with_server(->(_n, _req) { [200, body] }) do |base, captured|
        client = client_for(base)
        model = entry[:full].call(client)
        request = captured.fetch(0)
        assert_equal "GET", request[:method], entry[:id]
        assert_equal "/data/#{entry[:id]}", request[:path], entry[:id]
        assert_equal KEY, request[:api_key], entry[:id]
        assert_equal "application/json", request[:accept], entry[:id]
        assert_includes request[:user_agent], "bigdatacloud-ruby/#{BigDataCloud::VERSION}"
        assert_equal entry[:query], query_hash(request[:query]), entry[:id]
        refute_match(/(?:^|&)key=/, request[:query], entry[:id])
        assert_decoded(model, JSON.parse(body), BigDataCloud::Models::Catalog.fields(entry[:id]), entry[:id])
      end
    end
  end

  def test_unset_optional_params_are_omitted
    CASES.each do |entry|
      body = File.read(File.join(FIXTURES, "#{entry[:id]}.json"))
      with_server(->(_n, _req) { [200, body] }) do |base, captured|
        entry[:minimal].call(client_for(base))
        query = query_hash(captured.fetch(0)[:query])
        refute query.key?("key")
        if entry[:minimal_query]
          assert_equal entry[:minimal_query], query, entry[:id]
        else
          entry[:absent].each { |name| refute query.key?(name), "#{entry[:id]} sent #{name}" }
        end
      end
    end
  end

  def test_missing_boolean_and_number_stay_nil
    data = JSON.parse(File.read(File.join(FIXTURES, "hazard-report.json")))
    data["isAnycast"] = nil
    data.delete("hostingLikelihood")
    data.delete("isKnownAsTorServer")
    model = BigDataCloud::Models.build("hazard-report", data)

    assert_nil model.is_anycast
    assert_nil model.hosting_likelihood
    assert_nil model.is_known_as_tor_server
    refute_equal false, model.is_anycast
    refute_equal 0, model.hosting_likelihood
  end

  def test_unknown_fields_are_kept_on_raw_and_extra
    data = JSON.parse(File.read(File.join(FIXTURES, "ip-geolocation.json")))
    data["country"]["zzFutureCountry"] = "kept"
    model = BigDataCloud::Models.build("ip-geolocation", data)

    assert_equal "kept-by-passthrough", model.raw["zzUnknownFutureField"]
    assert_equal "kept-by-passthrough", model.extra["zzUnknownFutureField"]
    assert_equal "kept", model.country.extra["zzFutureCountry"]
    assert_equal "kept", model.country.raw["zzFutureCountry"]
  end

  def test_is_anycast_round_trips_when_present
    data = JSON.parse(File.read(File.join(FIXTURES, "hazard-report.json")))
    data["isAnycast"] = true
    model = BigDataCloud::Models.build("hazard-report", data)
    assert_equal true, model.is_anycast
  end

  def test_user_agent_and_version
    agent = BigDataCloud::HttpClient::USER_AGENT
    assert_equal "bigdatacloud-ruby/#{BigDataCloud::VERSION} (Ruby #{RUBY_VERSION})", agent
    assert_match(/\A\d+\.\d+\.\d+\z/, BigDataCloud::VERSION)
  end

  def test_blank_key_is_a_configuration_error
    error = assert_raises(BigDataCloud::ConfigurationError) { BigDataCloud::Client.new("  ") }
    assert_equal "Configuration", error.kind
    assert_kind_of BigDataCloud::Error, error
  end

  def test_from_environment_requires_the_env_var
    original = ENV["BIGDATACLOUD_API_KEY"]
    ENV.delete("BIGDATACLOUD_API_KEY")
    error = assert_raises(BigDataCloud::ConfigurationError) { BigDataCloud::Client.from_environment }
    assert_equal "Configuration", error.kind
    refute_includes error.message, "test-key"
  ensure
    ENV["BIGDATACLOUD_API_KEY"] = original unless original.nil?
  end

  def test_invalid_arguments_do_not_send_a_request
    client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:9", timeout: 1, max_retries: 0)
    assert_raises(BigDataCloud::ConfigurationError) { client.ip_geolocation.get_country_info(" ") }
    assert_raises(BigDataCloud::ConfigurationError) { client.ip_geolocation.get_asn_info("") }
    assert_raises(BigDataCloud::ConfigurationError) { client.ip_geolocation.parse_user_agent(" ") }
    assert_raises(BigDataCloud::ConfigurationError) { client.verification.validate_phone("", "us") }
    assert_raises(BigDataCloud::ConfigurationError) { client.verification.verify_email(" ") }
    assert_raises(BigDataCloud::ConfigurationError) { client.reverse_geocoding.reverse_geocode(91, 0) }
    assert_raises(BigDataCloud::ConfigurationError) { client.reverse_geocoding.reverse_geocode(0, 181) }
    assert_raises(BigDataCloud::ConfigurationError) { client.reverse_geocoding.reverse_geocode(-90, -180.1) }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_receiving_from(BigDataCloud::EXAMPLE_ASN, batch_size: 51) }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_bgp_prefixes(batch_size: 1001) }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_networks_by_cidr(BigDataCloud::EXAMPLE_CIDR, subnets_batch_size: 21) }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_asn_info_full(BigDataCloud::EXAMPLE_ASN, peers_cap: 51) }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_networks_by_cidr(BigDataCloud::EXAMPLE_CIDR, depth_limit: 0) }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_asn_rank_list(sort: "nope") }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_asn_rank_list(order: "sideways") }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_bgp_prefixes(sort: "rank") }
    assert_raises(BigDataCloud::ConfigurationError) { client.network_engineering.get_tor_exit_nodes(sort: "rank") }
  end

  def test_coordinates_at_the_edges_are_accepted
    body = File.read(File.join(FIXTURES, "reverse-geocode.json"))
    with_server(->(_n, _req) { [200, body] }) do |base, captured|
      client_for(base).reverse_geocoding.reverse_geocode(-90, 180)
      query = query_hash(captured.fetch(0)[:query])
      assert_equal "-90.0", query["latitude"]
      assert_equal "180.0", query["longitude"]
    end
  end

  def test_error_kinds
    samples = [
      [403, '{"status":403,"description":"The API key is not valid"}', "AccessDenied"],
      [403, '{"status":403,"description":"Monthly quota exceeded"}', "AccessDenied"],
      [403, '{"status":403,"description":"access denied"}', "AccessDenied"],
      [403, '{"status":403,"description":"the maximum allowed amount of monthly api requests has been reached"}', "QuotaExceeded"],
      [403, '{"status":403,"description":"access denied or your quota limit has been exceeded"}', "InvalidKey"],
      [403, '{"status":403,"description":"Forbidden"}', "AccessDenied"],
      [404, '{"status":404,"description":"no valid entry"}', "NotFound"],
      [400, '{"status":400,"description":"bad request"}', "InvalidRequest"],
      [400, '{"status":401,"description":"invalid coordinates"}', "InvalidRequest"],
      [401, '{"status":401,"description":"unauthorised"}', "InvalidRequest"],
      [405, '{"status":405,"description":"The requested IP address is not valid"}', "InvalidRequest"]
    ]

    samples.each do |status, body, kind|
      with_server(->(_n, _req) { [status, body] }) do |base, _captured|
        error = assert_raises(BigDataCloud::Error) { client_for(base).ip_geolocation.get(ip: BigDataCloud::EXAMPLE_IP) }
        assert_equal kind, error.kind
        assert_equal status, error.status_code
        assert_equal "/data/ip-geolocation", error.path
        refute_includes error.message, KEY
        refute_includes error.response_body.to_s, KEY
      end
    end
  end

  def test_error_redacts_the_api_key
    body = %({"status":403,"description":"access denied or your quota limit has been exceeded for #{KEY}"})
    with_server(->(_n, _req) { [403, body] }) do |base, _captured|
      error = assert_raises(BigDataCloud::Error) { client_for(base).ip_geolocation.get }
      assert_equal "InvalidKey", error.kind
      refute_includes error.message, KEY
      refute_includes error.message, KEY[0, 4]
      refute_includes error.description, KEY
      refute_includes error.response_body, KEY
      assert_includes error.message, "[redacted]"
    end
  end

  def test_api_key_whitespace_is_not_sent
    body = File.read(File.join(FIXTURES, "user-risk.json"))
    with_server(->(_n, _req) { [200, body] }) do |base, captured|
      client_for(base, api_key: "  #{KEY}  \n").ip_geolocation.get_user_risk
      assert_equal KEY, captured.fetch(0)[:api_key]
    end
  end

  def test_a_timeout_makes_exactly_three_attempts
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    accepted = Queue.new
    thread = Thread.new do
      loop { accepted << server.accept }
    rescue IOError, SystemCallError
      nil
    end
    client = nil
    begin
      client = BigDataCloud::Client.new(
        KEY,
        base_url: "http://127.0.0.1:#{port}",
        timeout: 0.2,
        max_retries: 2,
        sleeper: ->(_seconds) {}
      )
      error = assert_raises(BigDataCloud::Error) { client.ip_geolocation.get }
      assert_equal "Network", error.kind
      deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 1
      sleep 0.01 while accepted.size < 3 && Process.clock_gettime(Process::CLOCK_MONOTONIC) < deadline
      assert_equal 3, accepted.size
    ensure
      client&.close
      server.close
      thread.join(2)
      accepted.size.times { accepted.pop.close rescue nil }
    end
  end

  def test_a_503_makes_exactly_three_attempts
    with_server(->(*) { [503, '{"description":"unavailable"}'] }) do |base, captured|
      error = assert_raises(BigDataCloud::Error) do
        client_for(
          base,
          max_retries: BigDataCloud::HttpClient::DEFAULT_MAX_RETRIES,
          sleeper: ->(_seconds) {}
        ).ip_geolocation.get
      end
      assert_equal "Server", error.kind
      assert_equal 503, error.status_code
      assert_equal 3, captured.length
    end
  end

  def test_a_client_reuses_its_connection
    body = File.read(File.join(FIXTURES, "user-risk.json"))
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    accepts = 0
    mutex = Mutex.new
    thread = Thread.new do
      sock = server.accept
      mutex.synchronize { accepts += 1 }
      2.times do
        loop do
          line = sock.gets
          break if line.nil? || line == "\r\n"
        end
        sock.write(
          "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\n" \
          "Content-Length: #{body.bytesize}\r\nConnection: keep-alive\r\n\r\n#{body}"
        )
      end
    rescue IOError, SystemCallError
      nil
    end
    client = nil
    begin
      client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:#{port}", timeout: 2, max_retries: 0)
      2.times { client.ip_geolocation.get_user_risk }
      assert_equal 1, mutex.synchronize { accepts }
    ensure
      client&.close
      server.close
      thread.join(2)
    end
  end

  def test_ipv6_address_counts_stay_exact
    confidence = JSON.parse(File.read(File.join(FIXTURES, "ipv6-with-confidence.json")))
    model = BigDataCloud::Models.build("ip-geolocation-with-confidence", confidence)
    addresses = 4_835_703_278_458_516_698_824_704
    assert_instance_of Integer, model.network.total_addresses
    assert_equal addresses, model.network.total_addresses
    assert_equal addresses.to_s, model.network.total_addresses.to_s

    listing = JSON.parse(File.read(File.join(FIXTURES, "ipv6-network-by-cidr.json")))
    networks = BigDataCloud::Models.build("network-by-cidr", listing)
    announced = 39_614_081_257_132_168_796_771_975_168
    assert_instance_of Integer, networks.networks[0].total_announced
    assert_equal announced, networks.networks[0].total_announced
    assert_equal announced, networks.networks[0].size
    assert_instance_of Integer, networks.networks[1].total_addresses
    assert_equal announced, networks.networks[1].total_addresses
  end

  def test_server_errors_are_retried_then_raised
    attempts = 0
    delays = []
    handler = lambda do |_n, _req|
      attempts += 1
      [500, '{"status":500,"description":"temporary"}']
    end
    with_server(handler) do |base, captured|
      error = assert_raises(BigDataCloud::Error) do
        client_for(base, max_retries: 1, sleeper: ->(seconds) { delays << seconds }).ip_geolocation.get
      end
      assert_equal "Server", error.kind
      assert_equal 500, error.status_code
      assert_equal 2, captured.length
      assert_equal 1, delays.length
      assert delays.first.positive?
    end
    assert_equal 2, attempts
  end

  def test_retry_succeeds_on_a_later_attempt
    body = File.read(File.join(FIXTURES, "user-risk.json"))
    delays = []
    handler = lambda do |n, _req|
      n < 3 ? [503, '{"status":503,"description":"busy"}'] : [200, body]
    end
    with_server(handler) do |base, captured|
      model = client_for(
        base, max_retries: 2, sleeper: ->(seconds) { delays << seconds }
      ).ip_geolocation.get_user_risk
      assert_equal 3, captured.length
      assert_equal 2, delays.length
      assert_operator delays[1], :>, delays[0]
      refute_nil model.risk
    end
  end

  def test_network_failure_is_a_network_error
    error = assert_raises(BigDataCloud::Error) do
      BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:9", timeout: 1, max_retries: 0).ip_geolocation.get
    end
    assert_equal "Network", error.kind
    assert_nil error.status_code
    refute_includes error.message, KEY
  end

  def test_deprecated_aliases_call_the_canonical_endpoint
    body = File.read(File.join(FIXTURES, "asn-info-full.json"))
    previous = Warning[:deprecated]
    Warning[:deprecated] = true
    with_server(->(_n, _req) { [200, body] }) do |base, captured|
      _out, err = (capture_io do
        client_for(base).network_engineering.get_asn_info_extended(BigDataCloud::EXAMPLE_ASN)
      end)
      assert_match(/deprecated/, err)
      assert_equal "/data/asn-info-full", captured.fetch(0)[:path]
    end

    prefix_body = File.read(File.join(FIXTURES, "prefixes-list.json"))
    with_server(->(_n, _req) { [200, prefix_body] }) do |base, captured|
      _out, err = (capture_io do
        client_for(base).network_engineering.get_bgp_prefixes(BigDataCloud::EXAMPLE_ASN, ipv4: false)
      end)
      assert_match(/isv4/, err)
      assert_equal "false", query_hash(captured.fetch(0)[:query])["isv4"]
    end
  ensure
    Warning[:deprecated] = previous
  end

  def test_positional_ip_still_works
    body = File.read(File.join(FIXTURES, "network-by-ip.json"))
    with_server(->(_n, _req) { [200, body] }) do |base, captured|
      client_for(base).ip_geolocation.get_network_by_ip(BigDataCloud::EXAMPLE_IP)
      assert_equal BigDataCloud::EXAMPLE_IP, query_hash(captured.fetch(0)[:query])["ip"]
    end
    with_server(->(_n, _req) { [200, body] }) do |base, captured|
      client_for(base).verification.validate_phone_by_ip(BigDataCloud::EXAMPLE_PHONE_NATIONAL, BigDataCloud::EXAMPLE_IP)
      assert_equal BigDataCloud::EXAMPLE_IP, query_hash(captured.fetch(0)[:query])["ip"]
    end
  end

  def test_groups_are_exposed
    client = BigDataCloud::Client.new(KEY)
    refute_nil client.ip_geolocation
    refute_nil client.reverse_geocoding
    refute_nil client.verification
    refute_nil client.network_engineering
  end

  def test_split_into_polygons_empty_input
    assert_equal [], BigDataCloud::ConfidenceArea.split_into_polygons([])
    assert_equal [], BigDataCloud::ConfidenceArea.split_into_polygons(nil)
  end

  def test_split_into_polygons_multi_polygon
    points = []
    3.times do |poly|
      base = poly * 10
      points << point(base, 0) << point(base, 1) << point(base + 1, 1) << point(base, 0)
    end
    rings = BigDataCloud::ConfidenceArea.split_into_polygons(points)
    assert_equal 3, rings.length
    rings.each { |ring| assert_equal 4, ring.length }
  end

  def test_trailing_unclosed_ring_is_not_dropped
    points = [
      point(0, 0), point(0, 1), point(1, 1), point(0, 0),
      point(5, 5), point(5, 6), point(6, 6)
    ]
    rings = BigDataCloud::ConfidenceArea.split_into_polygons(points)
    assert_equal 2, rings.length
  end

  def test_live_ip_geolocation
    client = live_client
    geo = client.ip_geolocation.get(ip: BigDataCloud::EXAMPLE_IP)
    assert_equal BigDataCloud::EXAMPLE_IP, geo.ip
    refute_nil geo.country
  end

  def test_live_hazard_report_logs_is_anycast
    client = live_client
    hazard = client.ip_geolocation.get_hazard_report(ip: BigDataCloud::EXAMPLE_IP)
    puts "live hazardReport.isAnycast=#{hazard.is_anycast.inspect} for #{BigDataCloud::EXAMPLE_IP}"
    assert_includes [true, false, nil], hazard.is_anycast
  end

  def test_live_reverse_geocode
    client = live_client
    place = client.reverse_geocoding.reverse_geocode(BigDataCloud::EXAMPLE_LATITUDE, BigDataCloud::EXAMPLE_LONGITUDE)
    refute_nil place.country_name
  end

  def test_live_asn_info
    client = live_client
    asn = client.ip_geolocation.get_asn_info(BigDataCloud::EXAMPLE_ASN)
    assert_equal BigDataCloud::EXAMPLE_ASN, asn.asn
  end

  def test_live_country_info
    client = live_client
    info = client.ip_geolocation.get_country_info("au")
    refute_nil info.name
    assert_equal "AU", info.iso_alpha2
  end

  def test_live_invalid_key_does_not_echo_the_key
    live_client
    error = assert_raises(BigDataCloud::Error) do
      BigDataCloud::Client.new("not-a-real-key").ip_geolocation.get(ip: BigDataCloud::EXAMPLE_IP)
    end
    assert_equal 403, error.status_code
    assert_includes %w[InvalidKey QuotaExceeded AccessDenied], error.kind
    refute_includes error.message, "not-a-real-key"
  end

  def test_configuration_error_is_not_an_argument_error
    refute_operator BigDataCloud::ConfigurationError, :<, ArgumentError
    error = BigDataCloud::Error.new("down", kind: "Server")
    assert_nil error.status_code
    assert_nil error.response_body
  end

  def test_base_url_must_be_https_except_on_loopback
    assert_raises(BigDataCloud::ConfigurationError) { BigDataCloud::Client.new(KEY, base_url: "http://example.com") }
    assert_raises(BigDataCloud::ConfigurationError) { BigDataCloud::Client.new(KEY, base_url: "ftp://127.0.0.1") }
    BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:9", timeout: 1, max_retries: 0).close
    BigDataCloud::Client.new(KEY, base_url: "http://localhost:9", timeout: 1, max_retries: 0).close
    BigDataCloud::Client.new(KEY, base_url: "http://[::1]:9", timeout: 1, max_retries: 0).close
    BigDataCloud::Client.new(KEY, base_url: "https://api-bdc.net").close
  end

  def test_api_key_rejects_characters_outside_printable_ascii
    ["bad key", "bad\nkey", "bad\u00e9key"].each do |secret|
      error = assert_raises(BigDataCloud::ConfigurationError) { BigDataCloud::Client.new(secret) }
      refute_includes error.message, secret
      refute_includes error.message, secret.strip
    end
  end

  def test_inspect_and_pretty_print_omit_the_api_key
    client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:9", timeout: 1, max_retries: 0)
    printed = +"#{client.inspect}\n"
    PP.pp(client, printed)
    [client, client.ip_geolocation, client.reverse_geocoding, client.verification, client.network_engineering].each do |object|
      refute_includes object.inspect, KEY
      PP.pp(object, printed)
    end
    refute_includes printed, KEY
  ensure
    client&.close
  end

  def test_optional_ip_is_stripped_and_small_coordinates_are_plain_decimals
    body = File.read(File.join(FIXTURES, "user-risk.json"))
    with_server(->(_n, _req) { [200, body] }) do |base, captured|
      client_for(base).ip_geolocation.get(ip: "  #{BigDataCloud::EXAMPLE_IP}  ")
      assert_equal BigDataCloud::EXAMPLE_IP, query_hash(captured.fetch(0)[:query])["ip"]
    end
    place = File.read(File.join(FIXTURES, "reverse-geocode.json"))
    with_server(->(_n, _req) { [200, place] }) do |base, captured|
      client_for(base).reverse_geocoding.reverse_geocode(0.00001, 0)
      query = query_hash(captured.fetch(0)[:query])
      assert_equal "0.00001", query["latitude"]
      refute_includes query["latitude"], "e"
    end
  end

  def test_response_inspect_to_h_and_equality
    data = JSON.parse(File.read(File.join(FIXTURES, "user-risk.json")))
    model = BigDataCloud::Models.build("user-risk", data)
    assert_equal data, model.to_h
    assert_equal model, BigDataCloud::Models.build("user-risk", data)
    refute_includes model.inspect, "snakes"
    assert_operator model.inspect.bytesize, :<, 10_000
  end

  def test_empty_null_and_non_json_success_bodies_are_server_errors
    ["", "null", "not-json"].each do |body|
      with_server(->(*) { [200, body] }) do |base, _captured|
        error = assert_raises(BigDataCloud::Error) { client_for(base).ip_geolocation.get }
        assert_equal "Server", error.kind, body.inspect
        assert_equal 200, error.status_code
        assert_nil error.cause
      end
    end
  end

  def test_a_non_object_success_body_is_a_server_error
    ["[1,2]", '"x"', "42", "true", "null"].each do |body|
      with_server(->(*) { [200, body] }) do |base, _captured|
        error = assert_raises(BigDataCloud::Error) { client_for(base).ip_geolocation.get }
        assert_equal "Server", error.kind, body
        assert_equal 200, error.status_code
        assert_nil error.cause
        refute_includes error.message, body
      end
    end
  end

  def test_a_decode_failure_does_not_leak_the_key_through_cause
    bodies = [
      "not json x-bdc-key: #{KEY}",
      "see #{KEY} in this text"
    ]
    bodies.each do |body|
      with_server(->(*) { [200, body] }) do |base, _captured|
        error = assert_raises(BigDataCloud::Error) { client_for(base).ip_geolocation.get }
        assert_equal "Server", error.kind
        assert_no_key_in_error_chain(error)
      end
    end
  end

  def test_501_and_520_are_retried_three_times_and_429_is_not
    [501, 520].each do |status|
      with_server(->(*) { [status, '{"description":"no"}'] }) do |base, captured|
        error = assert_raises(BigDataCloud::Error) do
          client_for(base, max_retries: BigDataCloud::HttpClient::DEFAULT_MAX_RETRIES, sleeper: ->(_seconds) {}).ip_geolocation.get
        end
        assert_equal "Server", error.kind
        assert_equal status, error.status_code
        assert_equal 3, captured.length
      end
    end

    with_server(->(*) { [429, '{"description":"slow down"}'] }) do |base, captured|
      error = assert_raises(BigDataCloud::Error) do
        client_for(base, max_retries: BigDataCloud::HttpClient::DEFAULT_MAX_RETRIES, sleeper: ->(_seconds) {}).ip_geolocation.get
      end
      assert_equal "InvalidRequest", error.kind
      assert_equal 429, error.status_code
      assert_equal 1, captured.length
    end
  end

  def test_the_default_retry_budget_is_three_attempts
    with_server(->(*) { [500, '{"description":"down"}'] }) do |base, captured|
      client = BigDataCloud::Client.new(KEY, base_url: base, timeout: 2, sleeper: ->(_seconds) {})
      @open_clients << client
      error = assert_raises(BigDataCloud::Error) { client.ip_geolocation.get }
      assert_equal "Server", error.kind
      assert_equal 3, captured.length
    end
  end

  def test_a_redirect_is_not_followed_and_the_key_is_not_forwarded
    other = TCPServer.new("127.0.0.1", 0)
    other_port = other.addr[1]
    other_hits = Queue.new
    other_thread = Thread.new do
      sock = other.accept
      other_hits << read_headers(sock)
      sock.write("HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: close\r\n\r\n{}")
    rescue IOError, SystemCallError
      nil
    end
    origin = TCPServer.new("127.0.0.1", 0)
    origin_port = origin.addr[1]
    origin_hits = Queue.new
    origin_thread = Thread.new do
      sock = origin.accept
      origin_hits << read_headers(sock)
      target = "http://localhost:#{other_port}/data/ip-geolocation"
      sock.write("HTTP/1.1 302 Found\r\nLocation: #{target}\r\nContent-Length: 0\r\nConnection: close\r\n\r\n")
    rescue IOError, SystemCallError
      nil
    end
    client = nil
    begin
      client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:#{origin_port}", timeout: 2, max_retries: 2, sleeper: ->(_seconds) {})
      error = assert_raises(BigDataCloud::Error) { client.ip_geolocation.get }
      assert_equal "Server", error.kind
      assert_equal "unexpected redirect", error.message
      assert_equal 302, error.status_code
      assert_equal 1, origin_hits.size
      assert_includes origin_hits.pop, KEY
      deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 0.3
      sleep 0.01 while other_hits.empty? && Process.clock_gettime(Process::CLOCK_MONOTONIC) < deadline
      assert_equal 0, other_hits.size
    ensure
      client&.close
      origin.close
      other.close
      origin_thread.join(1)
      other_thread.join(1)
    end
  end

  def test_a_slow_body_cannot_outrun_the_timeout
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    thread = Thread.new do
      sock = server.accept
      read_headers(sock)
      sock.write("HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: 40\r\nConnection: close\r\n\r\n")
      40.times do
        sleep 0.25
        sock.write("x")
      end
    rescue IOError, SystemCallError
      nil
    end
    client = nil
    started = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    begin
      client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:#{port}", timeout: 0.4, max_retries: 0)
      error = assert_raises(BigDataCloud::Error) { client.ip_geolocation.get }
      elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC) - started
      assert_equal "Network", error.kind
      assert_operator elapsed, :<, 2
    ensure
      client&.close
      server.close
      thread.join(1)
    end
  end

  def test_an_interrupted_request_does_not_leak_into_the_next_call
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    thread = Thread.new do
      2.times do |index|
        sock = server.accept
        read_headers(sock)
        sleep 0.3 if index.zero?
        body = %({"risk":"response-#{index}"})
        sock.write("HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: #{body.bytesize}\r\nConnection: close\r\n\r\n#{body}")
      rescue IOError, SystemCallError
        nil
      end
    end
    client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:#{port}", timeout: 2, max_retries: 0)
    begin
      assert_raises(Timeout::Error) { Timeout.timeout(0.1) { client.ip_geolocation.get_user_risk } }
      model = client.ip_geolocation.get_user_risk
      assert_equal "response-1", model.raw["risk"]
    ensure
      client.close
      server.close
      thread.join(2)
    end
  end

  def test_killing_a_request_does_not_leak_into_the_next_call
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    thread = Thread.new do
      2.times do |index|
        sock = server.accept
        read_headers(sock)
        sleep 0.3 if index.zero?
        body = %({"risk":"response-#{index}"})
        sock.write("HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: #{body.bytesize}\r\nConnection: close\r\n\r\n#{body}")
      rescue IOError, SystemCallError
        nil
      end
    end
    client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:#{port}", timeout: 2, max_retries: 0)
    worker = nil
    begin
      worker = Thread.new { client.ip_geolocation.get_user_risk }
      sleep 0.05
      worker.kill
      worker.join
      model = client.ip_geolocation.get_user_risk
      assert_equal "response-1", model.raw["risk"]
    ensure
      worker&.kill
      client.close
      server.close
      thread.join(2)
    end
  end

  def test_a_forked_client_does_not_share_responses
    server_read, server_write = IO.pipe
    server_pid = fork do
      server_read.close
      server = TCPServer.new("127.0.0.1", 0)
      server_write.puts(server.addr[1])
      server_write.close
      loop do
        sock = server.accept
        Thread.new(sock) do |client_sock|
          loop do
            headers = read_headers(client_sock)
            break if headers.nil?

            token = "none"
            headers.each_line do |line|
              next unless line.start_with?("GET ")

              query = line.split(" ", 3)[1].to_s.split("?", 2)[1].to_s
              pair = URI.decode_www_form(query).to_h
              token = pair["ip"] if pair["ip"]
            end
            body = JSON.generate("echo" => token)
            client_sock.write("HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: #{body.bytesize}\r\nConnection: keep-alive\r\n\r\n#{body}")
          end
        rescue IOError, SystemCallError
          nil
        ensure
          client_sock.close rescue nil
        end
      end
    rescue IOError, SystemCallError
      exit! 0
    end
    server_write.close
    port = server_read.gets.to_i
    server_read.close
    client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:#{port}", timeout: 2, max_retries: 0)
    client.ip_geolocation.get_user_risk(ip: "parent")
    children = 4.times.map do |child_index|
      fork do
        ok = 5.times.all? do |call_index|
          token = "c#{child_index}m#{call_index}"
          client.ip_geolocation.get_user_risk(ip: token).raw["echo"] == token
        end
        exit!(ok ? 0 : 1)
      end
    end
    codes = children.map { |child| Process.wait2(child).last.exitstatus }
    assert_equal [0, 0, 0, 0], codes
  ensure
    client&.close
    if server_pid
      Process.kill("TERM", server_pid)
      Process.wait(server_pid)
    end
  end

  def test_a_malformed_status_line_is_a_server_error
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    thread = Thread.new do
      sock = server.accept
      read_headers(sock)
      sock.write("NOT HTTP\r\n\r\n")
    rescue IOError, SystemCallError
      nil
    end
    client = nil
    begin
      client = BigDataCloud::Client.new(KEY, base_url: "http://127.0.0.1:#{port}", timeout: 2, max_retries: 0)
      error = assert_raises(BigDataCloud::Error) { client.ip_geolocation.get }
      assert_equal "Server", error.kind
      refute_includes error.message, KEY
    ensure
      client&.close
      server.close
      thread.join(1)
    end
  end

  def assert_no_key_in_error_chain(error)
    refute_includes error.message, KEY
    refute_includes error.inspect, KEY
    refute_includes error.full_message, KEY
    cause = error.cause
    while cause
      refute_includes cause.message, KEY
      refute_includes cause.inspect, KEY
      refute_includes cause.full_message, KEY
      cause = cause.cause
    end
    assert_nil error.cause
  end

  private

  def read_headers(sock)
    headers = +""
    while (line = sock.gets)
      headers << line
      break if line == "\r\n"
    end
    headers.empty? ? nil : headers
  end

  def point(latitude, longitude)
    Struct.new(:latitude, :longitude).new(latitude, longitude)
  end

  def client_for(base, api_key: KEY, **options)
    options = { timeout: 2, max_retries: 0 }.merge(options)
    client = BigDataCloud::Client.new(api_key, base_url: base, **options)
    (@open_clients ||= []) << client
    client
  end

  def live_client
    key = ENV["BIGDATACLOUD_API_KEY"]
    skip "Set BIGDATACLOUD_API_KEY to run live integration tests." if key.nil? || key.strip.empty?

    BigDataCloud::Client.from_environment(timeout: 20)
  end

  def query_hash(query_string)
    return {} if query_string.nil? || query_string.empty?

    URI.decode_www_form(query_string).to_h
  end

  def assert_decoded(model, data, fields, label)
    assert_equal data, model.raw, label
    if data.is_a?(Hash) && data.key?("zzUnknownFutureField")
      assert_equal data["zzUnknownFutureField"], model.extra["zzUnknownFutureField"], label
    end
    Array(fields).each do |field|
      name = field["name"]
      next unless data.is_a?(Hash) && data.key?(name)

      value = data[name]
      got = model[name]
      snake = BigDataCloud::Models::Response.camel_to_snake(name)
      assert model.respond_to?(snake), "#{label} missing reader #{snake}"
      assert_equal got, model.public_send(snake), "#{label} #{snake}"

      type = field["type"].to_s
      if value.nil?
        assert_nil got, "#{label} #{name}"
      elsif type == "object" && value.is_a?(Hash)
        assert_instance_of BigDataCloud::Models::Response, got, "#{label} #{name}"
        assert_decoded(got, value, field["fields"], "#{label}.#{name}")
      elsif type.start_with?("array") && value.is_a?(Array) && field["fields"] && !field["fields"].empty?
        assert_equal value.length, got.length, "#{label} #{name}"
        value.each_with_index do |item, index|
          if item.is_a?(Hash)
            assert_decoded(got[index], item, field["fields"], "#{label}.#{name}[#{index}]")
          else
            assert_equal item, got[index], "#{label} #{name}"
          end
        end
      else
        assert_equal value, got, "#{label} #{name}"
      end
    end
  end

  def with_server(handler)
    @open_clients = []
    captured = []
    server = WEBrick::HTTPServer.new(
      BindAddress: "127.0.0.1",
      Port: 0,
      Logger: WEBrick::Log.new(File::NULL),
      AccessLog: [],
      DoNotReverseLookup: true
    )
    server.mount_proc "/" do |req, res|
      captured << {
        method: req.request_method,
        path: req.path,
        query: req.query_string.to_s,
        api_key: req["x-bdc-key"],
        accept: req["Accept"],
        user_agent: req["User-Agent"]
      }
      status, body = handler.call(captured.length, req)
      res.status = status
      res["Content-Type"] = "application/json"
      res.body = body
    end

    thread = Thread.new { server.start }
    deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 3
    until server.status == :Running
      raise "stub server did not start" if Process.clock_gettime(Process::CLOCK_MONOTONIC) > deadline

      sleep 0.01
    end

    begin
      yield "http://127.0.0.1:#{server.config[:Port]}", captured
    ensure
      Array(@open_clients).each do |client|
        client.close
      rescue StandardError
        nil
      end
      server.shutdown
      thread.join(2)
    end
  end
end
