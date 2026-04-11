module BigDataCloud
  module Models
    class PhoneValidationResponse < Base
      attr_accessor :is_valid, :e164_format, :international_format,
                    :national_format, :line_type, :location
      attr_model :country, CountryInfo
    end

    class EmailVerificationResponse < Base
      attr_accessor :input_data, :is_valid, :is_syntax_valid,
                    :is_mail_server_defined, :is_known_spammer_domain,
                    :is_disposable, :is_valid_for_receiving
    end
  end
end
