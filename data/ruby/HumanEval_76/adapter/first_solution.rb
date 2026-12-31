# Returns true if the number +x+ is a simple power of +n+, and false otherwise.
#
# +x+ is a simple power of +n+ if <tt>n**k == x</tt> for some integer +k+.
#
# Both arguments are Integers of any size, and they may be zero or negative.
#
# @param x [Integer] the number to check
# @param n [Integer] the base
# @return [Boolean]
#
# @example
#   simple_power?(1, 4) # => true
#   simple_power?(2, 2) # => true
#   simple_power?(8, 2) # => true
#   simple_power?(3, 2) # => false
#   simple_power?(3, 1) # => false
#   simple_power?(5, 3) # => false
def simple_power?(x, n)
  return true if x == 1 # n**0
  return x == n if n.abs <= 1 # the powers of 0, 1 and -1 are only 1 and n

  power = n
  power *= n while power.abs < x.abs
  # The powers of a negative base alternate in sign, so compare the signed value.
  power == x
end
