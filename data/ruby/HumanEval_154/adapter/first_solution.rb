# Checks whether the second word, or any of its rotations, is a substring of
# the first word. The empty word is a substring of every word.
#
# @example
#   cycpattern_check("abcd", "abd")      # => false
#   cycpattern_check("hello", "ell")     # => true
#   cycpattern_check("whassup", "psus")  # => false
#   cycpattern_check("abab", "baa")      # => true
#   cycpattern_check("efef", "eeff")     # => false
#   cycpattern_check("himenss", "simen") # => true
#
# @param a [String] the word to search in
# @param b [String] the word whose rotations are searched for
# @return [Boolean] true if some rotation of b is a substring of a
def cycpattern_check(a, b)
  (0..b.length).any? { |i| a.include?(b[i..] + b[...i]) }
end
