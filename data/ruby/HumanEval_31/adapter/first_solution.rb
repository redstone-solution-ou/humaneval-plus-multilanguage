# Returns true if the given number is prime, and false otherwise.
#
# @param n [Integer]
# @return [Boolean]
#
# @example
#   prime?(6)     # => false
#   prime?(101)   # => true
#   prime?(11)    # => true
#   prime?(13441) # => true
#   prime?(61)    # => true
#   prime?(4)     # => false
#   prime?(1)     # => false
def prime?(n)
  return false if n < 2
  return true if n < 4
  return false if n.even?

  3.step(Integer.sqrt(n), 2).none? { |d| (n % d).zero? }
end
