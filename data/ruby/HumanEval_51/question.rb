# Returns +text+ with all of its vowels (a, e, i, o, u, in either case) removed.
#
# @param text [String]
# @return [String] a new string without vowels
#
# @example
#   remove_vowels("")                 # => ""
#   remove_vowels("abcdef\nghijklm")  # => "bcdf\nghjklm"
#   remove_vowels("abcdef")           # => "bcdf"
#   remove_vowels("aaaaa")            # => ""
#   remove_vowels("aaBAA")            # => "B"
#   remove_vowels("zbcd")             # => "zbcd"
def remove_vowels(text)
  raise NotImplementedError
end
