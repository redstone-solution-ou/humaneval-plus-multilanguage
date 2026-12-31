# Returns whichever of the two arrays of strings has the smaller total number
# of characters, summed over all of its strings.
#
# If both arrays have the same total number of characters, returns the first one.
#
# A character is a Unicode code point, not a byte or a UTF-16 code unit.
#
# @example
#   total_match([], [])                                                # => []
#   total_match(["hi", "admin"], ["hI", "Hi"])                         # => ["hI", "Hi"]
#   total_match(["hi", "admin"], ["hi", "hi", "admin", "project"])     # => ["hi", "admin"]
#   total_match(["hi", "admin"], ["hI", "hi", "hi"])                   # => ["hI", "hi", "hi"]
#   total_match(["4"], ["1", "2", "3", "4", "5"])                      # => ["4"]
#
# @param lst1 [Array<String>]
# @param lst2 [Array<String>]
# @return [Array<String>]
def total_match(lst1, lst2)
  lst1.sum(&:length) <= lst2.sum(&:length) ? lst1 : lst2
end
