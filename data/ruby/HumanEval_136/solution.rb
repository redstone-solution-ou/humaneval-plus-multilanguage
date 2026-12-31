# Returns a two-element array [a, b], where a is the largest of the negative
# integers and b is the smallest of the positive integers in numbers.
# If there are no negative or no positive integers, the corresponding element
# is nil.
#
# Examples:
#
#   largest_smallest_integers([2, 4, 1, 3, 5, 7]) # => [nil, 1]
#   largest_smallest_integers([])                 # => [nil, nil]
#   largest_smallest_integers([0])                # => [nil, nil]
#
# @param numbers [Array<Integer>]
# @return [Array(Integer, Integer)] either element may be nil
def largest_smallest_integers(numbers)
  [numbers.select(&:negative?).max, numbers.select(&:positive?).min]
end
