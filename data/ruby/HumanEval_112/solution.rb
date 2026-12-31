# Deletes from the string +s+ every character that also appears in the string
# +c+, then checks whether the resulting string is a palindrome.
#
# A string is called a palindrome if it reads the same backward as forward.
#
# Returns a two-element array containing the resulting string and
# +true+ or +false+ for the palindrome check.
#
# @param s [String] the string to delete characters from
# @param c [String] the characters to delete, each taken literally
# @return [Array(String, Boolean)] the resulting string and the check
#
# @example
#   reverse_delete("abcde", "ae")     # => ["bcd", false]
#   reverse_delete("abcdef", "b")     # => ["acdef", false]
#   reverse_delete("abcdedcba", "ab") # => ["cdedc", true]
def reverse_delete(s, c)
  # String#delete is avoided: it gives "-", "^" and "\\" a special meaning.
  result = s.each_char.reject { |char| c.include?(char) }.join
  [result, result == result.reverse]
end
