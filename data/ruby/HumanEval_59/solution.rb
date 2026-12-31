# Returns the largest prime factor of +n+. Assumes that +n+ is greater than 1
# and is not a prime.
#
# @param n [Integer]
# @return [Integer]
#
# @example
#   largest_prime_factor(13195) # => 29
#   largest_prime_factor(2048)  # => 2
def largest_prime_factor(n)
  largest = 1
  factor = 2
  while factor * factor <= n
    while (n % factor).zero?
      largest = factor
      n /= factor
    end
    factor += 1
  end
  n > 1 ? n : largest
end
