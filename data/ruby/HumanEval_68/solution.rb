# Given an array representing a branch of a tree that has non-negative integer
# nodes, plucks one of the nodes and returns it.
#
# The plucked node is the node with the smallest even value. If several nodes
# have the same smallest even value, the one with the smallest index is plucked.
#
# The plucked node is returned as a two-element array, [smallest_value, index].
# If there are no even values or the given array is empty, returns [].
#
# Constraints:
# * 0 <= arr.length <= 10000
# * every node value is >= 0
#
# @example 2 is the smallest even value, and it is at index 1
#   pluck([4, 2, 3]) # => [2, 1]
#
# @example 2 is the smallest even value, and it is at index 1
#   pluck([1, 2, 3]) # => [2, 1]
#
# @example An empty array has no node to pluck
#   pluck([]) # => []
#
# @example 0 is the smallest value; there are two zeros, so the first one is chosen
#   pluck([5, 0, 3, 0, 4, 2]) # => [0, 1]
#
# @param arr [Array<Integer>] the node values
# @return [Array<Integer>] [smallest_value, index], or [] if there is no even value
def pluck(arr)
  arr.each_with_index.select { |value, _index| value.even? }.min || []
end
