# Given an array of integers, returns the array in strange order.
#
# Strange sorting is when you start with the minimum value, then take the
# maximum of the remaining integers, then the minimum, and so on.
#
# The given array is not modified.
#
# @param list [Array<Integer>]
# @return [Array<Integer>]
#
# @example
#   strange_sort_list([1, 2, 3, 4]) # => [1, 4, 2, 3]
#   strange_sort_list([5, 5, 5, 5]) # => [5, 5, 5, 5]
#   strange_sort_list([])           # => []
def strange_sort_list(list)
  sorted = list.sort
  Array.new(sorted.length) { |i| i.even? ? sorted.shift : sorted.pop }
end
