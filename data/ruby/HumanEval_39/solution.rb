WITNESSES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37].freeze

# Miller-Rabin primality test, deterministic for all 64-bit integers.
def prime_number?(num)
  return false if num < 2

  WITNESSES.each { |p| return num == p if (num % p).zero? }

  d = num - 1
  s = 0
  while d.even?
    d >>= 1
    s += 1
  end

  WITNESSES.all? do |a|
    x = a.pow(d, num)
    next true if x == 1 || x == num - 1

    (s - 1).times.any? do
      x = x.pow(2, num)
      x == num - 1
    end
  end
end

# Returns the n-th number (counting from 1) that is both a Fibonacci number
# and a prime number.
#
# @param n [Integer] the 1-based position
# @return [Integer] the n-th prime Fibonacci number
#
# @example
#   prime_fib(1) # => 2
#   prime_fib(2) # => 3
#   prime_fib(3) # => 5
#   prime_fib(4) # => 13
#   prime_fib(5) # => 89
def prime_fib(n)
  a = 1
  b = 2
  count = 0
  loop do
    count += 1 if prime_number?(b)
    return b if count == n

    a, b = b, a + b
  end
end
