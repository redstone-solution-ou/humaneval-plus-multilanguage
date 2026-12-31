# Returns the second smallest distinct element of a list of integers.
#
# Duplicates count as a single element. Returns +nil+ if there is no such
# element.
#
# @param numbers [Array<Integer>] the list of integers
# @return [Integer, nil] the second smallest element, or +nil+ if there is none
#
# @example
#   next_smallest([1, 2, 3, 4, 5]) # => 2
#   next_smallest([5, 1, 4, 3, 2]) # => 2
#   next_smallest([])              # => nil
#   next_smallest([1, 1])          # => nil
def next_smallest(numbers)
  raise NotImplementedError
end
