# frozen_string_literal: true

# Swaps the case of every letter of +s+ (lowercase becomes uppercase and
# vice versa) and keeps all the other characters as they are.
# If +s+ contains no letters, returns +s+ reversed instead.
#
# The string may contain non-ASCII text. A character is a Unicode code point,
# not a byte or a UTF-16 unit, and the string is reversed code point by code
# point. A letter is any character of the Unicode category L (<tt>\p{L}</tt>).
# Letters are converted one at a time with the full Unicode case mapping, so
# one letter can become several characters ("ß" becomes "SS"). A letter that is
# neither uppercase nor lowercase (for example "中", or the titlecase "ǅ")
# stays as it is, but it still counts as a letter.
#
# @param s [String]
# @return [String]
#
# @example
#   solve("1234") # => "4321"
#   solve("ab")   # => "AB"
#   solve("#a@C") # => "#A@c"
def solve(s)
  raise NotImplementedError
end
