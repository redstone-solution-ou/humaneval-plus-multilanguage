# Returns the largest index of an element which is not greater than or equal
# to the element immediately preceding it. If no such element exists, returns -1.
# The given array will not contain duplicate values.
#
# @param arr [Array<Numeric>]
# @return [Integer]
#
# @example
#   can_arrange([1, 2, 4, 3, 5]) # => 3
#   can_arrange([1, 2, 3])       # => -1
def can_arrange(arr)
  (arr.length - 1).downto(1).find { |i| arr[i] < arr[i - 1] } || -1
end
