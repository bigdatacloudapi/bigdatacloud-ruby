module BigDataCloud
  # Raised when the BigDataCloud API returns an error response.
  class Error < StandardError
    attr_reader :status_code, :response_body, :api_description

    # @param api_description [String, nil] the API's own "description" field,
    #   when present. BigDataCloud REST errors are shaped
    #   {"status":403,"description":"..."} — e.g.
    #   "access denied or your quota limit has been exceeded".
    def initialize(message, status_code: 0, response_body: "", api_description: nil)
      super(message)
      @status_code     = status_code
      @response_body   = response_body
      @api_description = api_description
    end
  end
end
