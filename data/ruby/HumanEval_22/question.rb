# Filters the given array of arbitrary Ruby values, keeping only the integers.
#
# @param values [Array<Object>] values of any type
# @return [Array<Integer>] the integers of +values+, in their original order
#
# @example
#   filter_integers(["a", 3.14, 5]) # => [5]
#   filter_integers([1, 2, 3, "abc", {}, []]) # => [1, 2, 3]
def filter_integers(values)
  raise NotImplementedError
end
