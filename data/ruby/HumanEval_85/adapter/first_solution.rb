# Returns the sum of the even elements that are at odd indices
# of a non-empty array of integers. Indices start at 0.
#
# @param numbers [Array<Integer>] a non-empty array of integers
# @return [Integer] the sum of the even elements at odd indices
#
# @example
#   add([4, 2, 6, 7]) # => 2
def add(numbers)
  numbers.each_with_index.sum { |n, i| i.odd? && n.even? ? n : 0 }
end
