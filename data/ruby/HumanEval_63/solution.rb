# The FibFib number sequence is a sequence similar to the Fibonacci sequence
# that is defined as follows:
#
#   fibfib(0) == 0
#   fibfib(1) == 0
#   fibfib(2) == 1
#   fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
#
# Efficiently computes the n-th element of the FibFib number sequence.
#
# @param n [Integer] the non-negative index of the element
# @return [Integer] the n-th element of the sequence
#
# @example
#   fibfib(1) # => 0
#   fibfib(5) # => 4
#   fibfib(8) # => 24
def fibfib(n)
  a, b, c = 0, 0, 1
  n.times { a, b, c = b, c, a + b + c }
  a
end
