# Returns all the words of the string +s+ that contain exactly +n+ consonants,
# in the order in which they appear in +s+.
#
# If +s+ is empty, returns an empty array.
#
# Note: you may assume that +s+ contains only letters and spaces.
#
# @param s [String] the words, separated by spaces
# @param n [Integer] the natural number of consonants
# @return [Array<String>] the matching words
#
# @example
#   select_words("Mary had a little lamb", 4) # => ["little"]
#   select_words("Mary had a little lamb", 3) # => ["Mary", "lamb"]
#   select_words("simple white space", 2)     # => []
#   select_words("Hello world", 4)            # => ["world"]
#   select_words("Uncle sam", 3)              # => ["Uncle"]
def select_words(s, n)
  s.split.select { |word| word.count("^aeiouAEIOU") == n }
end
