# Returns an array of size n, such that the value for each i from 1 to n is
# the factorial of i if i is even, or the sum of the numbers from 1 to i
# otherwise.
#
# i starts from 1, so the value for i is at index i - 1 of the array.
# The factorial of i is the product of the numbers from 1 to i
# (1 * 2 * ... * i).
#
# Example:
#
#   f(5) # => [1, 2, 6, 24, 15]
#
# @param n [Integer] the size of the array
# @return [Array<Integer>] the values for i from 1 to n
def f(n)
  factorial = 1
  (1..n).map do |i|
    factorial *= i
    i.even? ? factorial : i * (i + 1) / 2
  end
end
