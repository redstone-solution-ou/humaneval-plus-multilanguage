# Returns the largest number that divides +n+ evenly and is smaller than +n+.
#
# @param n [Integer] an integer greater than 1
# @return [Integer] the largest proper divisor of +n+
#
# @example
#   largest_divisor(15) # => 5
def largest_divisor(n)
  factor = 2
  while factor * factor <= n
    return n / factor if (n % factor).zero?

    factor += 1
  end
  1
end
