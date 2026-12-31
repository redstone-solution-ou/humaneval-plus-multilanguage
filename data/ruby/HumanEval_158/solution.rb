# Returns the word with the maximum number of unique characters.
#
# The list contains different words. If several words have the maximum number
# of unique characters, returns the one that comes first in lexicographical
# order.
#
# @param words [Array<String>] the words to compare
# @return [String] the word with the most unique characters
#
# @example
#   find_max(["name", "of", "string"]) # => "string"
#   find_max(["name", "enam", "game"]) # => "enam"
#   find_max(["aaaaaaa", "bb", "cc"])  # => "aaaaaaa"
def find_max(words)
  words.min_by { |word| [-word.chars.uniq.size, word] }
end
