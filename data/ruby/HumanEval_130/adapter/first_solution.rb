# Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians
# in the last couple of centuries. However, what people don't know is the
# Tribonacci sequence. The Tribonacci sequence is defined by the recurrence:
#
#   t(1) = 3
#   t(n) = 1 + n / 2, if n is even.
#   t(n) = t(n - 1) + t(n - 2) + t(n + 1), if n is odd.
#
# For example:
#
#   t(2) = 1 + (2 / 2) = 2
#   t(4) = 3
#   t(3) = t(2) + t(1) + t(4)
#        = 2 + 3 + 3 = 8
#
# You are given a non-negative integer n. Return an array of the first n + 1
# numbers of the Tribonacci sequence, t(0) to t(n), as floats.
#
# @param n [Integer] a non-negative integer
# @return [Array<Float>] the first n + 1 numbers of the sequence
#
# @example
#   tri(3) # => [1.0, 3.0, 2.0, 8.0]
def tri(n)
  (0..n).each_with_object([]) do |i, seq|
    seq << if i == 1
             3.0
           elsif i.even?
             1 + i / 2.0
           else
             # t(i + 1) has an even index, so it comes from the direct formula.
             seq[i - 1] + seq[i - 2] + 1 + (i + 1) / 2.0
           end
  end
end
