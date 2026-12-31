# Returns the sum of the digits of n, where the leading digit of a negative
# number is negative.
def signed_digit_sum(n)
  digits = n.abs.digits
  sum = digits.sum
  n.negative? ? sum - 2 * digits.last : sum
end

# Returns a new array with the given integers sorted in ascending order
# according to the sum of their digits.
#
# Note: if several items have the same sum of digits, they are ordered by
# their index in the original array.
#
# The leading digit of a negative number carries the minus sign: the digits
# of -12 are -1 and 2, so their sum is 1.
#
# @example
#   order_by_points([1, 11, -1, -11, -12]) # => [-1, -11, 1, -12, 11]
#   order_by_points([])                    # => []
#
# @param nums [Array<Integer>]
# @return [Array<Integer>]
def order_by_points(nums)
  nums.each_with_index
      .sort_by { |n, i| [signed_digit_sum(n), i] }
      .map(&:first)
end
