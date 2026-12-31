# Returns the number of times the digit 7 appears in the non-negative integers
# less than +n+ that are divisible by 11 or 13.
#
# @param n [Integer] the exclusive upper bound
# @return [Integer] the number of occurrences of the digit 7
#
# @example
#   fizz_buzz(50) # => 0
#   fizz_buzz(78) # => 2
#   fizz_buzz(79) # => 3
def fizz_buzz(n)
  (0...n).sum do |i|
    (i % 11).zero? || (i % 13).zero? ? i.to_s.count("7") : 0
  end
end
