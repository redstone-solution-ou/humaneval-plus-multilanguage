# Returns the sorted unique elements of a list.
#
# The elements are mutually comparable: all numbers or all strings.
# Numbers that are equal by value (such as 1 and 1.0) count as the same element.
#
# @param list [Array<Integer, Float, String>]
# @return [Array<Integer, Float, String>]
#
# @example
#   unique([5, 3, 5, 2, 3, 3, 9, 0, 123]) # => [0, 2, 3, 5, 9, 123]
def unique(list)
  # Array#uniq compares with eql?, which treats 1 and 1.0 as different,
  # so equal neighbours are grouped with == after sorting.
  list.sort.slice_when { |a, b| a != b }.map(&:first)
end
