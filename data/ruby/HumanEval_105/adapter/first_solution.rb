DIGIT_NAMES = %w[One Two Three Four Five Six Seven Eight Nine].freeze

# Given an array of integers, selects the integers that are between 1 and 9
# inclusive, sorts them, reverses the resulting array, and then replaces each
# digit by its corresponding name from
# "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
#
# For example:
#
#   arr = [2, 1, 1, 4, 5, 8, 2, 3]
#   # -> sorted   [1, 1, 2, 2, 3, 4, 5, 8]
#   # -> reversed [8, 5, 4, 3, 2, 2, 1, 1]
#   by_length(arr)
#   # => ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
#
# If the array is empty, returns an empty array:
#
#   by_length([]) # => []
#
# Any other number in the array is ignored:
#
#   by_length([1, -1, 55]) # => ["One"]
#
# @param arr [Array<Integer>]
# @return [Array<String>]
def by_length(arr)
  arr.select { |n| n.between?(1, 9) }
     .sort
     .reverse
     .map { |n| DIGIT_NAMES[n - 1] }
end
