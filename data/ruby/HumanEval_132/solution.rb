# frozen_string_literal: true

# Checks whether a string of square brackets contains nested brackets.
#
# The string contains only the characters "[" and "]". The method returns true
# if and only if there is a valid subsequence of brackets in which at least one
# bracket is nested.
#
# @param string [String] a string that contains only square brackets
# @return [Boolean] whether a valid subsequence has a nested bracket
#
# @example
#   nested?("[[]]")           # => true
#   nested?("[]]]]]]][[[[[]") # => false
#   nested?("[][]")           # => false
#   nested?("[]")             # => false
#   nested?("[[][]]")         # => true
#   nested?("[[]][[")         # => true
def nested?(string)
  # A subsequence need not be contiguous: "[[]]" is a subsequence when two
  # closing brackets follow the second opening bracket.
  first = string.index("[")
  return false if first.nil?

  second = string.index("[", first + 1)
  return false if second.nil?

  string[second..].count("]") >= 2
end
