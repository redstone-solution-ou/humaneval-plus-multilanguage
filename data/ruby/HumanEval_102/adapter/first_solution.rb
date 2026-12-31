# Returns the biggest even integer in the inclusive range from +x+ to +y+.
# Returns -1 if there is no such number.
#
# @param x [Integer] a positive integer, the lower bound of the range
# @param y [Integer] a positive integer, the upper bound of the range
# @return [Integer] the biggest even integer in the range, or -1
#
# @example
#   choose_num(12, 15) # => 14
#   choose_num(13, 12) # => -1
def choose_num(x, y)
  largest_even = y.even? ? y : y - 1
  largest_even >= x ? largest_even : -1
end
