# Returns +true+ if the integer +n+ is the cube of some integer,
# and +false+ otherwise.
#
# You may assume that the input is always valid.
#
# @param n [Integer] the number to test; it may be negative and arbitrarily large
# @return [Boolean] whether +n+ is a perfect cube
#
# @example
#   cube?(1)   # => true
#   cube?(2)   # => false
#   cube?(-1)  # => true
#   cube?(64)  # => true
#   cube?(0)   # => true
#   cube?(180) # => false
def cube?(n)
  magnitude = n.abs
  # Exact integer search: a floating-point cube root is imprecise for large values.
  root = (0..magnitude).bsearch { |r| r**3 >= magnitude }
  root**3 == magnitude
end
