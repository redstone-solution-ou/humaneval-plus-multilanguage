# Returns a new array that is identical to +numbers+ at the odd indices, while
# its values at the even indices are the values of +numbers+ at the even
# indices, but sorted in ascending order.
#
# @param numbers [Array<Integer, Float>]
# @return [Array<Integer, Float>]
#
# @example
#   sort_even([1, 2, 3])    # => [1, 2, 3]
#   sort_even([5, 6, 3, 4]) # => [3, 6, 5, 4]
def sort_even(numbers)
  raise NotImplementedError
end
