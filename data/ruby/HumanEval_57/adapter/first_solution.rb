# Returns true if the elements of the array are monotonically increasing or
# decreasing, false otherwise.
#
# @param numbers [Array<Numeric>]
# @return [Boolean]
#
# @example
#   monotonic?([1, 2, 4, 20])  # => true
#   monotonic?([1, 20, 4, 10]) # => false
#   monotonic?([4, 1, 0, -10]) # => true
def monotonic?(numbers)
  numbers.each_cons(2).all? { |a, b| a <= b } ||
    numbers.each_cons(2).all? { |a, b| a >= b }
end
