# Returns the number of vowels in the string +s+, which represents a word.
#
# Vowels in this case are 'a', 'e', 'i', 'o' and 'u', in lower or upper case.
# Here, 'y' is also a vowel, but only when it is at the end of the given word.
#
# @param s [String] the word
# @return [Integer] the number of vowels in the word
#
# @example
#   vowels_count("abcde") # => 2
#   vowels_count("ACEDY") # => 3
def vowels_count(s)
  count = s.count("aeiouAEIOU")
  count += 1 if s.end_with?("y", "Y")
  count
end
