# frozen_string_literal: true

module BigDataCloud
  module Api
    # Phone and email verification. Three keyed endpoints.
    class Verification
      include Request
      include SafeInspect

      def initialize(http)
        @http = http
      end

      # Validates a phone number in a known country. +country_code+ is the ISO code, for example "au".
      def validate_phone(number, country_code, locality_language: nil)
        fetch(
          "phone-number-validate",
          "number" => Params.required!(number, "number"),
          "countryCode" => Params.required!(country_code, "countryCode"),
          "localityLanguage" => locality_language
        )
      end

      # Validates a phone number. Pass +ip+ (positional or keyword) to select the country.
      # Omit +ip+ and the server uses the caller's address.
      def validate_phone_by_ip(number, *positional, ip: nil, locality_language: nil)
        if positional.length > 1 || (positional.any? && !ip.nil?)
          raise ConfigurationError, "ip must be passed once"
        end
        ip = positional.first unless positional.empty?

        fetch(
          "phone-number-validate-by-ip",
          "number" => Params.required!(number, "number"),
          "ip" => ip,
          "localityLanguage" => locality_language
        )
      end

      # Checks syntax, the mail server and whether the domain is disposable.
      def verify_email(email_address)
        fetch(
          "email-verify",
          "emailAddress" => Params.required!(email_address, "emailAddress")
        )
      end
    end
  end
end
