# Returns the number of distinct characters in +string+, regardless of case.
#
# A character is a Unicode code point (not a byte or a UTF-16 unit). Case is
# ignored by converting the string to lowercase with the full Unicode case
# mapping (as String#downcase does) before counting.
#
# @param string [String] a UTF-8 string, possibly empty or with non-ASCII text
# @return [Integer] the number of distinct characters
#
# @example
#   count_distinct_characters("xyzXYZ") # => 3
#   count_distinct_characters("Jerry")  # => 4
def count_distinct_characters(string)
  string.downcase.codepoints.uniq.size
end
