# frozen_string_literal: true

# Returns the sorted, unique elements that two arrays have in common.
#
# @example
#   common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121]) # => [1, 5, 653]
#   common([5, 3, 2, 8], [3, 2]) # => [2, 3]
#
# @param l1 [Array<Integer>]
# @param l2 [Array<Integer>]
# @return [Array<Integer>] the common elements in ascending order, without duplicates
def common(l1, l2)
  raise NotImplementedError
end
