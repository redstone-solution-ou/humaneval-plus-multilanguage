# Checks whether any two numbers in the given array are closer to each other
# than the given threshold.
#
# @param numbers [Array<Float>] the numbers to compare
# @param threshold [Float] the distance that two numbers must be under
# @return [Boolean] true if at least one pair is closer than the threshold
#
# @example
#   has_close_elements([1.0, 2.0, 3.0], 0.5) # => false
#   has_close_elements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3) # => true
def has_close_elements(numbers, threshold)
  numbers.combination(2).any? { |a, b| (a - b).abs < threshold }
end
