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
  raise NotImplementedError
end
