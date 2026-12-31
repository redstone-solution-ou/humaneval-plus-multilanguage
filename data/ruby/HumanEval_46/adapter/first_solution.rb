# The Fib4 number sequence is similar to the Fibonacci sequence and is
# defined as follows:
#
#   fib4(0) -> 0
#   fib4(1) -> 0
#   fib4(2) -> 2
#   fib4(3) -> 0
#   fib4(n) -> fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)
#
# Efficiently computes the n-th element of the Fib4 number sequence.
# Do not use recursion.
#
# @param n [Integer] the non-negative index of the element
# @return [Integer] the n-th element of the sequence
#
# @example
#   fib4(5) # => 4
#   fib4(6) # => 8
#   fib4(7) # => 14
def fib4(n)
  a, b, c, d = 0, 0, 2, 0
  n.times { a, b, c, d = b, c, d, a + b + c + d }
  a
end
