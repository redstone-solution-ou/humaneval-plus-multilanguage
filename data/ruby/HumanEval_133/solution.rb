# Returns the sum of the squares of the given numbers, where each number is
# first rounded up to the nearest integer (its ceiling).
#
# @param numbers [Array<Integer, Float>] the numbers to round up and square
# @return [Integer] the sum of the squared ceilings
#
# @example
#   sum_squares([1, 2, 3])        # => 14
#   sum_squares([1, 4, 9])        # => 98
#   sum_squares([1, 3, 5, 7])     # => 84
#   sum_squares([1.4, 4.2, 0])    # => 29
#   sum_squares([-2.4, 1, 1])     # => 6
def sum_squares(numbers)
  numbers.sum { |number| number.ceil**2 }
end
