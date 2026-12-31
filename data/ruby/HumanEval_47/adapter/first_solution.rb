# Returns the median of the elements in the array +numbers+.
#
# When the array has an odd number of elements, the median is the middle
# element in sorted order. When it has an even number of elements, the median
# is the mean of the two middle elements, as a Float.
#
# @param numbers [Array<Integer, Float>] a non-empty array, in any order
# @return [Integer, Float] the median
#
# @example
#   median([3, 1, 2, 4, 5])              # => 3
#   median([-10, 4, 6, 1000, 10, 20])    # => 8.0
def median(numbers)
  sorted = numbers.sort
  mid = sorted.length / 2
  return sorted[mid] if sorted.length.odd?

  (sorted[mid - 1] + sorted[mid]) / 2.0
end
