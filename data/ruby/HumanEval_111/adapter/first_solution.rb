# Counts the letters of a string and returns those with the most repetitions.
#
# The string holds lowercase letters separated by spaces (U+0020). The result
# maps each letter that occurs the most often to its number of occurrences.
# If several letters have the same highest count, all of them are returned.
# The order of the entries in the hash does not matter.
#
# The string may hold non-ASCII text. A letter is a single Unicode code point,
# not a byte or a UTF-16 code unit.
#
# @param letters [String] letters separated by spaces, possibly empty
# @return [Hash{String => Integer}] the most frequent letters and their count
#
# @example
#   histogram("a b c")     # => {"a" => 1, "b" => 1, "c" => 1}
#   histogram("a b b a")   # => {"a" => 2, "b" => 2}
#   histogram("a b c a b") # => {"a" => 2, "b" => 2}
#   histogram("b b b b a") # => {"b" => 4}
#   histogram("")          # => {}
def histogram(letters)
  # The regexp splits on U+0020 only; split(" ") would split on any whitespace.
  counts = letters.split(/ /).reject(&:empty?).tally
  highest = counts.values.max
  counts.select { |_letter, count| count == highest }
end
