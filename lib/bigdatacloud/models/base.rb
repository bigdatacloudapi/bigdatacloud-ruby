module BigDataCloud
  module Models
    # Base model — converts a JSON hash into an object with accessor methods.
    # Uses snake_case accessors mapped from camelCase JSON keys.
    class Base
      def initialize(data = {})
        return unless data.is_a?(Hash)
        data.each do |key, value|
          setter = :"#{snake_case(key)}="
          send(setter, value) if respond_to?(setter, true)
        end
      end

      private

      def snake_case(str)
        str.to_s
           .gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2')
           .gsub(/([a-z\d])([A-Z])/, '\1_\2')
           .downcase
      end

      def self.attr_model(name, klass)
        define_method(name) { instance_variable_get(:"@#{name}") }
        define_method(:"#{name}=") do |val|
          instance_variable_set(:"@#{name}", val.is_a?(Hash) ? klass.new(val) : val)
        end
      end

      def self.attr_model_array(name, klass)
        define_method(name) { instance_variable_get(:"@#{name}") || [] }
        define_method(:"#{name}=") do |val|
          arr = Array(val).map { |v| v.is_a?(Hash) ? klass.new(v) : v }
          instance_variable_set(:"@#{name}", arr)
        end
      end
    end
  end
end
