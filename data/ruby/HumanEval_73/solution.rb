# Returns the minimum number of elements of +arr+ that need to be changed to
# make the array palindromic. A palindromic array reads the same backwards and
# forwards. In one change, you can change one element to any other element.
#
# @param arr [Array<Integer>]
# @return [Integer]
#
# @example
#   smallest_change([1, 2, 3, 5, 4, 7, 9, 6]) # => 4
#   smallest_change([1, 2, 3, 4, 3, 2, 2])    # => 1
#   smallest_change([1, 2, 3, 2, 1])          # => 0
def smallest_change(arr)
  (0...arr.length / 2).count { |i| arr[i] != arr[-i - 1] }
end
