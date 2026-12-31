# Returns the greatest common divisor of two integers +a+ and +b+.
#
# @param a [Integer]
# @param b [Integer]
# @return [Integer]
#
# @example
#   greatest_common_divisor(3, 5)   # => 1
#   greatest_common_divisor(25, 15) # => 5
def greatest_common_divisor(a, b)
  a, b = b, a % b until b.zero?
  a.abs
end
