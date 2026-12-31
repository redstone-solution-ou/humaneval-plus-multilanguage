# Splits a string of words and returns an array of the words.
#
# - If +txt+ contains whitespace, it is split on whitespace.
# - If it contains no whitespace, it is split on commas (",").
# - If it contains no commas, returns the number of lowercase letters with an odd position in
#   the alphabet, where "a" is at position 0, "b" at 1, ... and "z" at 25.
#
# @param txt [String]
# @return [Array<String>, Integer]
#
# @example
#   split_words("Hello world!") # => ["Hello", "world!"]
#   split_words("Hello,world!") # => ["Hello", "world!"]
#   split_words("abcdef")       # => 3
def split_words(txt)
  # In both splits, a run of separators is one separator: no word is empty.
  if txt.match?(/[ \n\r\t]/)
    txt.split(/[[:space:]\u001c-\u001f]+/).reject(&:empty?)
  elsif txt.include?(",")
    txt.split(/[,[:space:]\u001c-\u001f]+/).reject(&:empty?)
  else
    txt.count("bdfhjlnprtvxz")
  end
end
