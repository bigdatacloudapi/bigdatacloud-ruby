# frozen_string_literal: true

module BigDataCloud
  module Api
    # Cheap client-side checks. Anything past these limits is the server's job.
    module Params
      module_function

      def compact(params)
        params.each_with_object({}) do |(key, value), out|
          next if value.nil?
          if value.is_a?(String)
            value = value.strip if key.to_s == "ip"
            next if value.strip.empty?
          end

          out[key] = value
        end
      end

      def required!(value, name)
        text = value.nil? ? "" : value.to_s.strip
        raise ConfigurationError, "#{name} must not be empty" if text.empty?

        text
      end

      def latitude!(value)
        coordinate!(value, "latitude", -90, 90)
      end

      def longitude!(value)
        coordinate!(value, "longitude", -180, 180)
      end

      def coordinate!(value, name, min, max)
        raise ConfigurationError, "#{name} is required" if value.nil?

        number = Float(value)
        unless number.finite? && number >= min && number <= max
          raise ConfigurationError, "#{name} must be between #{min} and #{max}"
        end
        number
      rescue ArgumentError, TypeError
        raise ConfigurationError, "#{name} must be a number"
      end

      def integer!(value, name, min: nil, max: nil)
        return nil if value.nil?
        unless value.is_a?(Integer)
          raise ConfigurationError, "#{name} must be an integer"
        end
        if !min.nil? && value < min
          raise ConfigurationError, "#{name} must be at least #{min}"
        end
        if !max.nil? && value > max
          raise ConfigurationError, "#{name} must be at most #{max}"
        end
        value
      end

      def one_of!(value, name, allowed)
        return nil if value.nil?

        text = value.to_s
        return text if allowed.include?(text)

        raise ConfigurationError, "#{name} must be one of #{allowed.join(', ')}"
      end

      def boolean!(value, name)
        return nil if value.nil?
        return value if value == true || value == false

        raise ConfigurationError, "#{name} must be a boolean"
      end
    end

    # inspect and pretty_print must not walk @http, which holds the API key.
    module SafeInspect
      def inspect
        "#<#{self.class}>"
      end

      def pretty_print(printer)
        printer.text(inspect)
      end
    end

    module Request
      private

      def fetch(endpoint_id, params)
        data = @http.get("/data/#{endpoint_id}", Params.compact(params))
        Models.build(endpoint_id, data)
      end
    end
  end
end
