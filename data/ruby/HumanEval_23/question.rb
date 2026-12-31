# Returns the length of the given string.
#
# The length is the number of characters, where a character is a Unicode
# code point (not a byte, a UTF-16 unit or a grapheme cluster).
#
# @param string [String] a UTF-8 string
# @return [Integer] the number of code points in the string
#
# @example
#   strlen("")    # => 0
#   strlen("abc") # => 3
def strlen(string)
  raise NotImplementedError
end
