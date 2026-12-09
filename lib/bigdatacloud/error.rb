# frozen_string_literal: true

module BigDataCloud
  # Error family for configuration failures and API responses.
  #
  # +kind+ is one of Configuration, InvalidKey, QuotaExceeded, AccessDenied,
  # NotFound, InvalidRequest, Server or Network. The API key is never included
  # in +message+, +description+ or +response_body+.
  class Error < StandardError
    KINDS = %w[
      Configuration
      InvalidKey
      QuotaExceeded
      AccessDenied
      NotFound
      InvalidRequest
      Server
      Network
    ].freeze

    attr_reader :kind, :status_code, :description, :path, :response_body

    # +description+ is the server's "description" field, when the body was JSON.
    # +api_description+ is accepted as an alias so existing callers keep working.
    def initialize(message, kind:, status_code: nil, description: nil, path: nil,
                   response_body: nil, api_description: nil)
      super(message)
      @kind = kind
      @status_code = status_code
      @description = description.nil? ? api_description : description
      @path = path
      @response_body = response_body
    end

    # Alias kept from 1.x.
    def api_description
      @description
    end
  end

  # Raised before a request when the key or an argument is unusable.
  class ConfigurationError < Error
    def initialize(message)
      super(message, kind: "Configuration")
    end
  end
end
