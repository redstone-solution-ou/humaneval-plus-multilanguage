# Returns an array of the prime numbers that are less than +n+,
# in ascending order.
#
# @param n [Integer] a non-negative integer
# @return [Array<Integer>] the primes less than +n+
#
# @example
#   count_up_to(5)  # => [2, 3]
#   count_up_to(11) # => [2, 3, 5, 7]
#   count_up_to(0)  # => []
#   count_up_to(20) # => [2, 3, 5, 7, 11, 13, 17, 19]
#   count_up_to(1)  # => []
#   count_up_to(18) # => [2, 3, 5, 7, 11, 13, 17]
def count_up_to(n)
  return [] if n <= 2

  sieve = Array.new(n, true)
  sieve[0] = sieve[1] = false
  (2..Integer.sqrt(n - 1)).each do |i|
    next unless sieve[i]

    (i * i).step(n - 1, i) { |j| sieve[j] = false }
  end
  (2...n).select { |i| sieve[i] }
end
