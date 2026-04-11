module BigDataCloud
  # Raised when the BigDataCloud API returns an error response.
  class Error < StandardError
    attr_reader :status_code, :response_body

    def initialize(message, status_code: 0, response_body: "")
      super(message)
      @status_code   = status_code
      @response_body = response_body
    end
  end
end
