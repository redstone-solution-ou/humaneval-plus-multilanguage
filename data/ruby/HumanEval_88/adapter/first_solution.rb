# Returns a sorted copy of an array of non-negative integers.
#
# The copy is sorted in ascending order if the sum of the first and the last
# elements of the given array is odd, and in descending order if that sum is
# even.
#
# The given array must not be modified.
#
# @param array [Array<Integer>] the non-negative integers to sort
# @return [Array<Integer>] a new, sorted array
#
# @example
#   sort_array([])                    # => []
#   sort_array([5])                   # => [5]
#   sort_array([2, 4, 3, 0, 1, 5])    # => [0, 1, 2, 3, 4, 5]
#   sort_array([2, 4, 3, 0, 1, 5, 6]) # => [6, 5, 4, 3, 2, 1, 0]
def sort_array(array)
  return [] if array.empty?

  sorted = array.sort
  (array.first + array.last).odd? ? sorted : sorted.reverse
end
