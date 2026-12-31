# From an array of integers, removes all elements that occur more than once.
# Keeps the order of the remaining elements the same as in the input.
#
# @param numbers [Array<Integer>]
# @return [Array<Integer>]
#
# @example
#   remove_duplicates([1, 2, 3, 2, 4]) # => [1, 3, 4]
def remove_duplicates(numbers)
  counts = numbers.tally
  numbers.select { |n| counts[n] == 1 }
end
