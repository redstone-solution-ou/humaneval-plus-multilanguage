# Splits a string of words separated by commas or spaces into words, and
# returns an array of the words.
#
# @param s [String] words separated by commas or spaces
# @return [Array<String>] the words, in order
#
# @example
#   words_string("Hi, my name is John")
#   # => ["Hi", "my", "name", "is", "John"]
#   words_string("One, two, three, four, five, six")
#   # => ["One", "two", "three", "four", "five", "six"]
def words_string(s)
  raise NotImplementedError
end
