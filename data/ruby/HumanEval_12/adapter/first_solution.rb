# Returns the longest string of an array of strings.
#
# If several strings share the greatest length, returns the first of them.
# Returns nil if the array is empty.
#
# The length of a string is its number of characters, where a character is a
# Unicode code point (not a byte or a UTF-16 code unit).
#
# @param strings [Array<String>] the strings to compare
# @return [String, nil] the first longest string, or nil for an empty array
#
# @example
#   longest([])                  # => nil
#   longest(["a", "b", "c"])     # => "a"
#   longest(["a", "bb", "ccc"])  # => "ccc"
def longest(strings)
  strings.reduce do |best, string|
    string.length > best.length ? string : best
  end
end
