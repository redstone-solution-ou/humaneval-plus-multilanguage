# Returns the greatest integer in +lst+ that is greater than zero and whose
# frequency is greater than or equal to its own value.
#
# The frequency of an integer is the number of times it appears in the array.
# Returns -1 if no such integer exists.
#
# @param lst [Array<Integer>] a non-empty array of positive integers
# @return [Integer]
#
# @example
#   search([4, 1, 2, 2, 3, 1])          # => 2
#   search([1, 2, 2, 3, 3, 3, 4, 4, 4]) # => 3
#   search([5, 5, 4, 4, 4])             # => -1
def search(lst)
  lst.tally.select { |value, count| value.positive? && count >= value }.keys.max || -1
end
