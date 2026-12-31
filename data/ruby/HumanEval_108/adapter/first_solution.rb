# Returns the number of elements of an array of integers whose sum of digits
# is greater than 0.
#
# If a number is negative, then its first signed digit is negative:
# for example, -123 has the signed digits -1, 2, and 3.
#
# @param numbers [Array<Integer>] integers of any size
# @return [Integer] the number of elements with a sum of signed digits > 0
#
# @example
#   count_nums([])            # => 0
#   count_nums([-1, 11, -11]) # => 1
#   count_nums([1, 1, 2])     # => 3
def count_nums(numbers)
  numbers.count { |number| signed_digit_sum(number).positive? }
end

# Sums the digits of an integer, where the first digit carries the sign.
def signed_digit_sum(number)
  digits = number.abs.digits # least significant digit first
  digits[-1] = -digits[-1] if number.negative?
  digits.sum
end
