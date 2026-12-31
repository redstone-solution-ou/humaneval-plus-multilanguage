# Returns a copy of +string+ with its lowercase characters converted to
# uppercase and its uppercase characters converted to lowercase. All other
# characters (including titlecase characters such as "ǅ") stay unchanged.
#
# The string is UTF-8 text, and a character is a Unicode code point, not a byte
# or a UTF-16 unit. The conversion uses the full Unicode case mappings, so the
# result can be longer than the input ("ß" becomes "SS"). A capital sigma "Σ"
# at the end of a word becomes the final sigma "ς", and "σ" elsewhere.
#
# @param string [String]
# @return [String]
#
# @example
#   flip_case("Hello") # => "hELLO"
def flip_case(string)
  raise NotImplementedError
end
