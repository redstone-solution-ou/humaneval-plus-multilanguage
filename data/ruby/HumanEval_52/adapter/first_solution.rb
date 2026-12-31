# Returns true if all numbers in the array +numbers+ are below +threshold+,
# and false otherwise.
#
# @param numbers [Array<Integer, Float>]
# @param threshold [Integer]
# @return [Boolean]
#
# @example
#   below_threshold?([1, 2, 4, 10], 100) # => true
#   below_threshold?([1, 20, 4, 10], 5)  # => false
def below_threshold?(numbers, threshold)
  numbers.all? { |number| number < threshold }
end
