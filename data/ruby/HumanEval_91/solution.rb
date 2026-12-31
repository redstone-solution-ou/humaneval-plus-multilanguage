# frozen_string_literal: true

# Counts the boredoms in a string of words.
#
# A boredom is a sentence that starts with the word "I".
# Sentences are delimited by '.', '?' or '!'.
#
# @param text [String] the string of words
# @return [Integer] the number of boredoms
#
# @example
#   count_boredoms("Hello world") # => 0
#   count_boredoms("The sky is blue. The sun is shining. I love this weather") # => 1
def count_boredoms(text)
  text.split(/[.?!]/).count do |sentence|
    sentence.gsub(/\A[[:space:]]+|[[:space:]]+\z/, "").start_with?("I ")
  end
end
