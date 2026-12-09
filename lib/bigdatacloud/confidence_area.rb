# frozen_string_literal: true

module BigDataCloud
  # Helper for working with confidence area point arrays.
  #
  # The +confidence_area+ field may encode multiple polygons in a flat array.
  # Do NOT treat the entire array as a single polygon ring.
  #
  # @example
  #   geo = client.ip_geolocation.get_with_confidence_area(ip: BigDataCloud::EXAMPLE_IP)
  #   polygons = BigDataCloud::ConfidenceArea.split_into_polygons(geo.confidence_area)
  #   polygons.each_with_index do |ring, i|
  #     puts "Ring #{i + 1}: #{ring.size} points"
  #   end
  module ConfidenceArea
    # Splits a flat confidence area point list into individual closed polygon rings.
    #
    # @param points [Array] Raw confidence_area points, each with latitude and longitude.
    # @return [Array<Array>] Closed polygon rings.
    def self.split_into_polygons(points)
      return [] if points.nil? || points.empty?

      polygons = []
      current  = []

      points.each do |point|
        if current.any?
          first = current.first
          if approx_equal(first.latitude, point.latitude) &&
             approx_equal(first.longitude, point.longitude)
            current << point
            polygons << current.dup if current.size >= 4
            current = []
            next
          end
        end
        current << point
      end

      # Handle unclosed trailing polygon
      if current.size >= 3
        current << current.first
        polygons << current
      end

      polygons
    end

    # Returns true when the confidence area encodes more than one polygon.
    def self.multi_polygon?(points)
      split_into_polygons(points).size > 1
    end

    def self.approx_equal(a, b)
      (a - b).abs < 1e-5
    end
    private_class_method :approx_equal
  end
end
