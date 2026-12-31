# Returns the prime factors of the integer +n+, ordered from smallest to largest.
#
# Each factor is listed as many times as it appears in the factorization,
# so +n+ is equal to the product of all the returned factors.
#
# @param n [Integer] the number to factorize
# @return [Array<Integer>] the prime factors in ascending order
#
# @example
#   factorize(8)  # => [2, 2, 2]
#   factorize(25) # => [5, 5]
#   factorize(70) # => [2, 5, 7]
def factorize(n)
  raise NotImplementedError
end
