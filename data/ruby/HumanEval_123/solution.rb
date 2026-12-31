# Given a positive integer n, return a sorted array of the odd numbers in its
# Collatz sequence.
#
# The Collatz conjecture is a conjecture in mathematics that concerns a sequence
# defined as follows: start with any positive integer n. Then each term is
# obtained from the previous term as follows: if the previous term is even, the
# next term is one half of the previous term. If the previous term is odd, the
# next term is 3 times the previous term plus 1. The conjecture is that no matter
# what value of n, the sequence will always reach 1.
#
# Note:
#   1. The Collatz sequence of 1 is [1].
#   2. The returned array is sorted in increasing order.
#
# @example
#   # The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1],
#   # so the odd numbers are only 1 and 5.
#   get_odd_collatz(5) # => [1, 5]
#
# @param n [Integer] a positive integer
# @return [Array<Integer>] the odd numbers of the sequence, in increasing order
def get_odd_collatz(n)
  odds = [1]
  while n > 1
    if n.odd?
      odds << n
      n = 3 * n + 1
    else
      n /= 2
    end
  end
  odds.sort
end
