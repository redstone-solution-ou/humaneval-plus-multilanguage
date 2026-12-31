# Given a positive integer +n+, returns the product of its odd digits.
# Returns 0 if all digits are even.
#
# @param n [Integer] a positive integer
# @return [Integer] the product of the odd digits, or 0 if there are none
#
# @example
#   digits(1)   # => 1
#   digits(4)   # => 0
#   digits(235) # => 15
def digits(n)
  odd_digits = n.digits.select(&:odd?)
  odd_digits.empty? ? 0 : odd_digits.reduce(:*)
end
