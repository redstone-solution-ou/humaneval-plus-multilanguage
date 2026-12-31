# Returns a two-element array with the sum and the product of all the integers
# in the given array.
#
# The sum of an empty array is 0 and the product of an empty array is 1.
#
# @param numbers [Array<Integer>]
# @return [Array(Integer, Integer)] the sum, then the product
#
# @example
#   sum_product([])           # => [0, 1]
#   sum_product([1, 2, 3, 4]) # => [10, 24]
def sum_product(numbers)
  [numbers.sum, numbers.reduce(1, :*)]
end
