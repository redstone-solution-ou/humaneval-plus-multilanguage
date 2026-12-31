# Returns the sum of the squares of the odd integers in +numbers+.
#
# Negative numbers and numbers that are not integers are ignored. A Float is
# never counted as an integer, even when it has no fractional part (3.0).
#
# Returns 0 if +numbers+ is empty.
#
# @param numbers [Array<Integer, Float>]
# @return [Integer]
#
# @example
#   double_the_difference([1, 3, 2, 0]) # => 10 (1 + 9 + 0 + 0)
#   double_the_difference([-1, -2, 0])  # => 0
#   double_the_difference([9, -2])      # => 81
#   double_the_difference([0])          # => 0
def double_the_difference(numbers)
  numbers.sum do |number|
    number.is_a?(Integer) && number.positive? && number.odd? ? number**2 : 0
  end
end
