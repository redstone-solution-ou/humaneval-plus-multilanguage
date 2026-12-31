# Returns an ordered version of the string +s+.
#
# In the ordered version, every word (words are separated by spaces) is
# replaced by a new word whose characters are arranged in ascending order
# of their character codes (ASCII values).
#
# Note: the order of the words and all the blank spaces of the sentence
# are preserved, including leading, trailing and repeated spaces.
#
# @param s [String] the sentence to reorder
# @return [String] the sentence with the characters of each word sorted
#
# @example
#   anti_shuffle("Hi")             # => "Hi"
#   anti_shuffle("hello")          # => "ehllo"
#   anti_shuffle("Hello World!!!") # => "Hello !!!Wdlor"
def anti_shuffle(s)
  s.gsub(/[^ ]+/) { |word| word.chars.sort.join }
end
