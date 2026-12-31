# Returns 2**n modulo p (be aware of numerics).
#
# @param n [Integer] the non-negative exponent
# @param p [Integer] the positive modulus
# @return [Integer] 2**n modulo p
#
# @example
#   modp(3, 5)      # => 3
#   modp(1101, 101) # => 2
#   modp(0, 101)    # => 1
#   modp(3, 11)     # => 8
#   modp(100, 101)  # => 1
def modp(n, p)
  raise NotImplementedError
end
