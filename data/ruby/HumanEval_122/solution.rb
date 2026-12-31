# Returns the sum of the elements with at most two digits among the first +k+
# elements of +arr+. The sign of a negative number does not count as a digit.
#
# Example:
#
#   add_elements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4) # => 24 (sum of 21 + 3)
#
# Constraints:
#
# 1. 1 <= arr.length <= 100
# 2. 1 <= k <= arr.length
#
# @param arr [Array<Integer>] a non-empty array of integers
# @param k [Integer] the number of leading elements to consider
# @return [Integer]
def add_elements(arr, k)
  arr.first(k).select { |x| x.abs < 100 }.sum
end
