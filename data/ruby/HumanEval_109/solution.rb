# Determines whether an array can be sorted in non-decreasing order using only
# right shift operations.
#
# One right shift moves every element of the array one position to the right;
# the last element moves to the starting position (index 0). The operation may
# be performed any number of times, including zero.
#
# Returns true if the sorted array can be obtained this way, false otherwise.
# Returns true if the given array is empty.
#
# Note: the elements of the given array are guaranteed to be unique.
#
# @example Two right shifts put the array in non-decreasing order
#   move_one_ball([3, 4, 5, 1, 2]) # => true
#
# @example No number of right shifts puts the array in non-decreasing order
#   move_one_ball([3, 5, 4, 1, 2]) # => false
#
# @param arr [Array<Integer>] the integers, in any order
# @return [Boolean] whether right shifts alone can sort the array
def move_one_ball(arr)
  # A rotation of a sorted array has at most one descent when read cyclically.
  # For i == 0, arr[i - 1] is the last element, which closes the cycle.
  arr.each_index.count { |i| arr[i - 1] > arr[i] } <= 1
end
