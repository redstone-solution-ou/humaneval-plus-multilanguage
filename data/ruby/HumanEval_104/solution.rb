# Given an array of positive integers, returns a sorted array of all the
# elements that do not contain any even digit.
#
# Note: the returned array is sorted in increasing order.
#
# @param numbers [Array<Integer>] positive integers
# @return [Array<Integer>] the elements without any even digit, in increasing order
#
# @example
#   unique_digits([15, 33, 1422, 1])     # => [1, 15, 33]
#   unique_digits([152, 323, 1422, 10])  # => []
def unique_digits(numbers)
  numbers.select { |number| number.digits.all?(&:odd?) }.sort
end
