# Computes the average of the integers from +n+ through +m+ (both included),
# rounds it to the nearest integer, and converts that to binary.
#
# An average that lies exactly halfway between two integers is rounded to the
# even one (for example, 26.5 is rounded to 26).
#
# @param n [Integer] a positive integer, the start of the range
# @param m [Integer] a positive integer, the end of the range
# @return [String, Integer] the rounded average as a binary string with the
#   prefix "0b", or -1 if +n+ is greater than +m+
#
# @example
#   rounded_avg(1, 5)   # => "0b11"
#   rounded_avg(7, 5)   # => -1
#   rounded_avg(10, 20) # => "0b1111"
#   rounded_avg(20, 33) # => "0b11010"
def rounded_avg(n, m)
  return -1 if n > m

  # The average of consecutive integers is the midpoint of the range.
  average = Rational(n + m, 2).round(half: :even)
  "0b#{average.to_s(2)}"
end
