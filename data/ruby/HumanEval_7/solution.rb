# Filters an array of strings, keeping only the ones that contain the given
# substring. The order of the strings is preserved.
#
# @param strings [Array<String>] the strings to filter
# @param substring [String] the substring to look for
# @return [Array<String>] the strings that contain +substring+
#
# @example
#   filter_by_substring([], "a")
#   # => []
#   filter_by_substring(["abc", "bacd", "cde", "array"], "a")
#   # => ["abc", "bacd", "array"]
def filter_by_substring(strings, substring)
  strings.select { |string| string.include?(substring) }
end
