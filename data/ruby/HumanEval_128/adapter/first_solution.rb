# Returns the sum of the magnitudes of the integers in +numbers+, multiplied
# by the product of the signs of all the numbers. The sign of a number is
# 1, -1 or 0.
#
# Returns +nil+ if +numbers+ is empty.
#
# @param numbers [Array<Integer>]
# @return [Integer, nil]
#
# @example
#   prod_signs([1, 2, 2, -4]) # => -9
#   prod_signs([0, 1])        # => 0
#   prod_signs([])            # => nil
def prod_signs(numbers)
  return nil if numbers.empty?

  sign = numbers.map { |n| n <=> 0 }.reduce(:*)
  sign * numbers.sum(&:abs)
end
