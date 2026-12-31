# Given a non-empty array of integers, return the sum of all of the odd
# elements that are in even positions (indices 0, 2, 4, ...).
#
# @param lst [Array<Integer>] a non-empty array of integers
# @return [Integer] the sum of the odd elements at even indices
#
# @example
#   solution([5, 8, 7, 1])        # => 12
#   solution([3, 3, 3, 3, 3])     # => 9
#   solution([30, 13, 24, 321])   # => 0
def solution(lst)
  lst.each_with_index.sum { |value, index| index.even? && value.odd? ? value : 0 }
end
