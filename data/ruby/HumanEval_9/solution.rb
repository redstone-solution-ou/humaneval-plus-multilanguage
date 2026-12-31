# Given an array of integers, returns the array of rolling maximums: the
# element at each index is the largest element found up to and including that
# index in the sequence.
#
# @param numbers [Array<Integer>]
# @return [Array<Integer>]
#
# @example
#   rolling_max([1, 2, 3, 2, 3, 4, 2]) # => [1, 2, 3, 3, 3, 4, 4]
def rolling_max(numbers)
  max = numbers.first
  numbers.map do |n|
    max = n if n > max
    max
  end
end
