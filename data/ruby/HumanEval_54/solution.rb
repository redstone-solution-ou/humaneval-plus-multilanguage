# Checks if two words have the same characters.
#
# The number of occurrences and the order of the characters do not matter.
#
# @param s0 [String]
# @param s1 [String]
# @return [Boolean]
#
# @example
#   same_chars("eabcdzzzz", "dddzzzzzzzddeddabc") # => true
#   same_chars("abcd", "dddddddabc")              # => true
#   same_chars("dddddddabc", "abcd")              # => true
#   same_chars("eabcd", "dddddddabc")             # => false
#   same_chars("abcd", "dddddddabce")             # => false
#   same_chars("eabcdzzzz", "dddzzzzzzzddddabc")  # => false
def same_chars(s0, s1)
  s0.chars.uniq.sort == s1.chars.uniq.sort
end
