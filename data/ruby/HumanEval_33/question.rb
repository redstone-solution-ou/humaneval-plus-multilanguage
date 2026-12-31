# Returns a new array that is identical to +list+ at the indices that are not
# divisible by three, while its values at the indices that are divisible by
# three are the values of +list+ at those same indices, but sorted.
#
# The elements of +list+ are mutually comparable (all numbers or all strings).
#
# @param list [Array<Integer>, Array<Float>, Array<String>]
# @return [Array<Integer>, Array<Float>, Array<String>]
#
# @example
#   sort_third([1, 2, 3])
#   # => [1, 2, 3]
#   sort_third([5, 6, 3, 4, 8, 9, 2])
#   # => [2, 6, 3, 4, 8, 9, 5]
def sort_third(list)
  raise NotImplementedError
end
