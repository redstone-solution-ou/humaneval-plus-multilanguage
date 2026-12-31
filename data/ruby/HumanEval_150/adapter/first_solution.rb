# Returns +x+ if +n+ is a prime number, and +y+ otherwise.
#
# @param n [Integer] the number to test for primality
# @param x [Integer] the value to return when +n+ is prime
# @param y [Integer] the value to return when +n+ is not prime
# @return [Integer]
#
# @example
#   x_or_y(7, 34, 12) # => 34
#   x_or_y(15, 8, 5)  # => 5
def x_or_y(n, x, y)
  prime_number?(n) ? x : y
end

def prime_number?(n)
  return false if n < 2

  (2..Integer.sqrt(n)).none? { |d| (n % d).zero? }
end
