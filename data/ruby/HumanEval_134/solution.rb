# Returns true if the last character of the given string is an alphabetical
# character (an ASCII letter, a-z or A-Z) and is not a part of a word, and
# false otherwise.
#
# Note: a "word" is a group of characters separated by spaces.
#
# @param txt [String]
# @return [Boolean]
#
# @example
#   last_char_is_a_letter?("apple pie")   # => false
#   last_char_is_a_letter?("apple pi e")  # => true
#   last_char_is_a_letter?("apple pi e ") # => false
#   last_char_is_a_letter?("")            # => false
def last_char_is_a_letter?(txt)
  txt.match?(/(?:\A| )[A-Za-z]\z/)
end
