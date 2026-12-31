# Concatenates an array of strings into a single string.
#
# The strings are UTF-8 and may hold non-ASCII text. A character is a Unicode
# code point, not a byte or a UTF-16 code unit.
#
# @param strings [Array<String>] the strings to concatenate, in order
# @return [String] the concatenation, or an empty string for an empty array
#
# @example
#   concatenate([])
#   # => ""
#   concatenate(["a", "b", "c"])
#   # => "abc"
def concatenate(strings)
  raise NotImplementedError
end
