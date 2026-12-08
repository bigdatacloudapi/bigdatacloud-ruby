# frozen_string_literal: true

module BigDataCloud
  module Models
    # Decodes one JSON object against a documented field list.
    #
    # Known fields are readable as snake_case methods and return nil when the
    # key is absent or JSON null. A missing boolean is never turned into false,
    # and a missing number is never turned into zero. Keys the schema does not
    # list are kept on +extra+, and the parsed object is kept on +raw+.
    class Response
      SNAKE_CACHE = {}
      SPEC_CACHE = {}

      def self.camel_to_snake(name)
        name.to_s
            .gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2')
            .gsub(/([a-z\d])([A-Z])/, '\1_\2')
            .tr("-", "_")
            .downcase
      end

      def self.snakes_for(fields)
        SNAKE_CACHE[fields.object_id] ||= Array(fields).each_with_object({}) do |field, map|
          map[camel_to_snake(field["name"])] = field["name"]
        end.freeze
      end

      def self.specs_for(fields)
        SPEC_CACHE[fields.object_id] ||= Array(fields).each_with_object({}) do |field, map|
          map[field["name"]] = field
        end.freeze
      end

      def initialize(data, fields)
        @raw = data
        @snakes = self.class.snakes_for(fields)
        @specs = self.class.specs_for(fields)
        @values = {}
        @extra = {}
        hydrate(data)
      end

      attr_reader :raw, :extra

      # Reads a documented field by its wire name, or an unknown key from +extra+.
      def [](key)
        wire = key.to_s
        return @values[wire] if @specs.key?(wire)
        mapped = @snakes[self.class.camel_to_snake(wire)]
        return @values[mapped] if mapped
        @extra[wire]
      end

      def method_missing(name, *args)
        return super unless args.empty? && !block_given?
        wire = @snakes[name.to_s]
        return super unless wire
        @values[wire]
      end

      def respond_to_missing?(name, include_private = false)
        @snakes.key?(name.to_s) || super
      end

      private

      def hydrate(data)
        return unless data.is_a?(Hash)

        data.each do |key, value|
          wire = key.to_s
          spec = @specs[wire]
          if spec
            @values[wire] = coerce(value, spec)
          else
            @extra[wire] = value
          end
        end
      end

      def coerce(value, spec)
        return nil if value.nil?

        type = spec["type"].to_s
        if type == "object"
          return value unless value.is_a?(Hash)

          Response.new(value, spec["fields"])
        elsif type.start_with?("array")
          return value unless value.is_a?(Array)

          child = spec["fields"]
          return value if child.nil? || child.empty?

          value.map { |item| item.is_a?(Hash) ? Response.new(item, child) : item }
        else
          value
        end
      end
    end
  end
end
