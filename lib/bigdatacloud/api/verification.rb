module BigDataCloud
  module Api
    # Phone & Email Verification package — 3 endpoints.
    class Verification
      def initialize(http)
        @http = http
      end

      # Validates a phone number. +country_code+ (e.g. "AU") is required.
      # If you know the caller's IP but not their country, use #validate_phone_by_ip instead.
      def validate_phone(phone_number, country_code)
        raise ArgumentError, "phone_number must not be empty" if phone_number.to_s.strip.empty?
        raise ArgumentError,
              'country_code is required for validate_phone (e.g. "AU"). ' \
              "If you know the caller's IP, use validate_phone_by_ip instead." if country_code.to_s.strip.empty?
        Models::PhoneValidationResponse.new(
          @http.get("phone-number-validate", { number: phone_number, countryCode: country_code })
        )
      end

      # Validates a phone number using +ip+ for country detection.
      # +ip+ must be the end user's IP address — never the server's.
      def validate_phone_by_ip(phone_number, ip)
        raise ArgumentError, "phone_number must not be empty" if phone_number.to_s.strip.empty?
        raise ArgumentError,
              "ip is required for validate_phone_by_ip — pass the end user's IP. " \
              "If you know the country, use validate_phone instead." if ip.to_s.strip.empty?
        Models::PhoneValidationResponse.new(
          @http.get("phone-number-validate-by-ip", { number: phone_number, ip: ip })
        )
      end

      # Verifies an email address — checks syntax, mail server, and disposable status.
      def verify_email(email_address)
        raise ArgumentError, "email_address must not be empty" if email_address.to_s.strip.empty?
        Models::EmailVerificationResponse.new(
          @http.get("email-verify", { emailAddress: email_address })
        )
      end
    end
  end
end
