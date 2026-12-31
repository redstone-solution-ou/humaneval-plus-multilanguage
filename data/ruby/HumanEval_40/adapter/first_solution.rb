# Returns +true+ if three elements at distinct positions in +numbers+
# sum to zero, and +false+ otherwise. The same value may be used more than
# once only if it appears more than once in the array.
#
# @param numbers [Array<Integer>]
# @return [Boolean]
#
# @example
#   triples_sum_to_zero?([1, 3, 5, 0])         # => false
#   triples_sum_to_zero?([1, 3, -2, 1])        # => true
#   triples_sum_to_zero?([1, 2, 3, 7])         # => false
#   triples_sum_to_zero?([2, 4, -5, 3, 9, 7])  # => true
#   triples_sum_to_zero?([1])                  # => false
def triples_sum_to_zero?(numbers)
  numbers.combination(3).any? { |triple| triple.sum.zero? }
end
