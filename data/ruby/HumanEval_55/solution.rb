# Returns the n-th Fibonacci number.
#
# @param n [Integer] a non-negative index
# @return [Integer] the n-th Fibonacci number
#
# @example
#   fib(10) # => 55
#   fib(1)  # => 1
#   fib(8)  # => 21
def fib(n)
  a = 0
  b = 1
  n.times { a, b = b, a + b }
  a
end
