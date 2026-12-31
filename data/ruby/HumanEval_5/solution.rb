# Inserts the number +delimiter+ between every two consecutive elements of
# the array +numbers+, and returns the result as a new array.
#
# @param numbers [Array<Integer>]
# @param delimiter [Integer]
# @return [Array<Integer>]
#
# @example
#   intersperse([], 4)        # => []
#   intersperse([1, 2, 3], 4) # => [1, 4, 2, 4, 3]
def intersperse(numbers, delimiter)
  numbers.flat_map { |number| [delimiter, number] }.drop(1)
end
