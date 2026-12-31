# The Brazilian factorial is defined as:
#
#   brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
#
# where n > 0.
#
# The method receives an integer and returns the special factorial of this
# integer.
#
# @example
#   special_factorial(4) # => 288
#
# @param n [Integer]
# @return [Integer]
def special_factorial(n)
  factorial = 1
  result = 1
  (1..n).each do |i|
    factorial *= i
    result *= factorial
  end
  result
end
