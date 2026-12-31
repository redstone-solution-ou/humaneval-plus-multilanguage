# Returns the list of all non-empty prefixes of the input string,
# from shortest to longest.
#
# A character is a Unicode code point (as in String#chars), not a byte,
# a UTF-16 unit or a grapheme cluster.
#
# @param string [String] a UTF-8 string
# @return [Array<String>] the prefixes, from shortest to longest
#
# @example
#   all_prefixes("abc") # => ["a", "ab", "abc"]
def all_prefixes(string)
  (1..string.length).map { |length| string[0, length] }
end
