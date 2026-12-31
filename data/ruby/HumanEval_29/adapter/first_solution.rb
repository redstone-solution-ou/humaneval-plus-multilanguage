# frozen_string_literal: true

# Filters an array of strings, keeping only the ones that start with the given
# prefix. The strings keep their original order, and duplicates are kept.
#
# Strings are UTF-8 and may hold non-ASCII text. A character is a Unicode code
# point, not a byte or a UTF-16 unit.
#
# @param strings [Array<String>] the strings to filter
# @param prefix [String] the prefix to look for
# @return [Array<String>] the strings that start with +prefix+
#
# @example
#   filter_by_prefix([], "a")
#   # => []
#   filter_by_prefix(["abc", "bcd", "cde", "array"], "a")
#   # => ["abc", "array"]
def filter_by_prefix(strings, prefix)
  strings.select { |string| string.start_with?(prefix) }
end
