# Returns true if n is a prime number.
def prime_number?(n)
  return false if n < 2
  return true if n < 4
  return false if n.even? || (n % 3).zero?

  limit = Integer.sqrt(n)
  divisor = 5
  while divisor <= limit
    return false if (n % divisor).zero? || (n % (divisor + 2)).zero?

    divisor += 6
  end
  true
end

# Finds the largest prime number in a list of integers and returns the sum of
# its digits. The list contains at least one prime number.
#
# @param numbers [Array<Integer>] the integers to search
# @return [Integer] the sum of the decimal digits of the largest prime
#
# @example
#   largest_prime_digit_sum([0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3]) # => 10
#   largest_prime_digit_sum([1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1]) # => 25
#   largest_prime_digit_sum([1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3]) # => 13
#   largest_prime_digit_sum([0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6]) # => 11
#   largest_prime_digit_sum([0, 81, 12, 3, 1, 21]) # => 3
#   largest_prime_digit_sum([0, 8, 1, 2, 1, 7]) # => 7
def largest_prime_digit_sum(numbers)
  largest = numbers.uniq.sort.reverse.find { |n| prime_number?(n) }
  largest.digits.sum
end
