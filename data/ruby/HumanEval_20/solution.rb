# Returns the two elements of +numbers+ that are closest to each other,
# in ascending order: <tt>[smaller, larger]</tt>.
#
# If several pairs are equally close, returns the pair whose first element
# comes earliest in +numbers+, then the one whose second element does.
#
# @param numbers [Array<Float>] a list of at least two numbers
# @return [Array(Float, Float)] the closest pair, smaller number first
#
# @example
#   find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2]) # => [2.0, 2.2]
#   find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0]) # => [2.0, 2.0]
def find_closest_elements(numbers)
  closest = nil
  distance = nil

  numbers.each_with_index do |a, i|
    ((i + 1)...numbers.length).each do |j|
      b = numbers[j]
      new_distance = (a - b).abs
      if distance.nil? || new_distance < distance
        distance = new_distance
        closest = [a, b].minmax
      end
    end
  end

  closest
end
