# Takes three numbers and returns true if one of them is equal to the sum of
# the other two and all three are integers (instances of Integer).
# Returns false in any other case. A Float is never an integer here, even when
# it has no fractional part (for example 3.0).
#
# @param x [Integer, Float]
# @param y [Integer, Float]
# @param z [Integer, Float]
# @return [Boolean]
#
# @example
#   any_int(5, 2, 7)       # => true
#   any_int(3, 2, 2)       # => false
#   any_int(3, -2, 1)      # => true
#   any_int(3.6, -2.2, 2)  # => false
def any_int(x, y, z)
  return false unless [x, y, z].all?(Integer)

  x == y + z || y == x + z || z == x + y
end
