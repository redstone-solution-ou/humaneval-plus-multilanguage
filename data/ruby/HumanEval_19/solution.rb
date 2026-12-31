NUMBER_WORDS = %w[zero one two three four five six seven eight nine].freeze

# Sorts a space-delimited string of number words from "zero" to "nine".
#
# Valid words are "zero", "one", "two", "three", "four", "five", "six",
# "seven", "eight" and "nine".
#
# @param numbers [String] number words separated by spaces
# @return [String] the same words, sorted from smallest to largest
#
# @example
#   sort_numbers("three one five") # => "one three five"
def sort_numbers(numbers)
  numbers.split.sort_by { |word| NUMBER_WORDS.index(word) }.join(" ")
end
