# Find how many times a given substring can be found in the original string.
# Count overlapping cases.
#
# @param string [String] the string to search in
# @param substring [String] the substring to look for
# @return [Integer] the number of occurrences, overlapping ones included
#
# @example
#   how_many_times("", "a")      # => 0
#   how_many_times("aaa", "a")   # => 3
#   how_many_times("aaaa", "aa") # => 3
def how_many_times(string, substring)
  last_start = string.length - substring.length
  (0..last_start).count { |i| string[i, substring.length] == substring }
end
