# Returns true if the given number is the product of exactly 3 prime numbers
# (not necessarily distinct), and false otherwise.
#
# The number +a+ is less than 100.
#
# @param a [Integer] the number to check
# @return [Boolean] whether +a+ is the product of 3 primes
#
# @example
#   multiply_prime?(30) # => true, because 30 = 2 * 3 * 5
def multiply_prime?(a)
  return false if a < 2

  count = 0
  divisor = 2
  while divisor * divisor <= a
    while (a % divisor).zero?
      a /= divisor
      count += 1
    end
    divisor += 1
  end
  count += 1 if a > 1

  count == 3
end
