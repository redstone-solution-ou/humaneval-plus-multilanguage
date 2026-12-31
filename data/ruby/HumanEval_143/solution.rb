# Returns true if +n+ is a prime number.
def prime_length?(n)
  return false if n < 2

  (2..Integer.sqrt(n)).none? { |d| (n % d).zero? }
end

# Returns the words of +sentence+ whose lengths are prime numbers, joined by
# single spaces, in the same order as in the original sentence.
#
# The sentence is a string of words separated by a space.
#
# Example 1:
#
#   words_in_sentence("This is a test") # => "is"
#
# Example 2:
#
#   words_in_sentence("lets go for swimming") # => "go for"
#
# Constraints:
# * 1 <= sentence.length <= 100
# * sentence contains only letters and the spaces between the words
#
# @param sentence [String]
# @return [String]
def words_in_sentence(sentence)
  sentence.split.select { |word| prime_length?(word.length) }.join(" ")
end
