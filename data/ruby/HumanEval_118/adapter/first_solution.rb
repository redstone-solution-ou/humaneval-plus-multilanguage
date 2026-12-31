# You are given a word. Your task is to find the closest vowel that stands
# between two consonants from the right side of the word (case sensitive).
#
# Vowels at the beginning and at the end of the word don't count. Return an
# empty string if no vowel meets the above condition.
#
# You may assume that the given string contains English letters only.
#
# @example
#   get_closest_vowel("yogurt") # => "u"
#   get_closest_vowel("FULL")   # => "U"
#   get_closest_vowel("quick")  # => ""
#   get_closest_vowel("ab")     # => ""
#
# @param word [String]
# @return [String]
def get_closest_vowel(word)
  (word.length - 2).downto(1) do |i|
    next unless vowel?(word[i])
    return word[i] if !vowel?(word[i - 1]) && !vowel?(word[i + 1])
  end
  ""
end

def vowel?(char)
  "aeiouAEIOU".include?(char)
end
