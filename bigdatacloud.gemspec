require_relative "lib/bigdatacloud/version"

Gem::Specification.new do |spec|
  spec.name        = "bigdatacloud"
  spec.version     = BigDataCloud::VERSION
  spec.authors     = ["BigDataCloud Pty Ltd"]
  spec.email       = ["support@bigdatacloud.com"]
  spec.summary     = "Official Ruby SDK for BigDataCloud APIs"
  spec.description = "Official Ruby SDK for BigDataCloud APIs — IP Geolocation, Reverse Geocoding, Phone & Email Verification, Network Engineering"
  spec.homepage    = "https://www.bigdatacloud.com"
  spec.license     = "MIT"

  spec.required_ruby_version = ">= 3.3"

  spec.metadata = {
    "homepage_uri"      => spec.homepage,
    "source_code_uri"   => "https://github.com/bigdatacloudapi/bigdatacloud-ruby",
    "documentation_uri" => "https://www.bigdatacloud.com/docs/sdks",
    "changelog_uri"     => "https://github.com/bigdatacloudapi/bigdatacloud-ruby/blob/main/CHANGELOG.md",
    "allowed_push_host" => "https://rubygems.org",
    "rubygems_mfa_required" => "true",
  }

  spec.files = Dir["lib/**/*.rb", "LICENSE", "README.md", "CHANGELOG.md"]
  spec.require_paths = ["lib"]

  # Zero runtime deps — stdlib net/http + json only
end
