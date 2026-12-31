# Splits a string of words and returns an array of the words.
#
# - If +txt+ contains a space, it is split on whitespace.
# - If it contains no space but contains a comma, it is split on commas
#   (and on any other whitespace).
# - Otherwise, returns the number of lowercase letters with an odd position in
#   the alphabet, where "a" is at position 0, "b" at 1, ... and "z" at 25.
#
# Empty words are never included in the array.
#
# @param txt [String]
# @return [Array<String>, Integer]
#
# @example
#   split_words("Hello world!") # => ["Hello", "world!"]
#   split_words("Hello,world!") # => ["Hello", "world!"]
#   split_words("abcdef")       # => 3
def split_words(txt)
  if txt.include?(" ")
    txt.split(" ")
  elsif txt.include?(",")
    txt.tr(",", " ").split(" ")
  else
    txt.count("bdfhjlnprtvxz")
  end
end
