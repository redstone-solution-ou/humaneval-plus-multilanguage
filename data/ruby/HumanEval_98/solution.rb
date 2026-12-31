# Given a string +s+, counts the uppercase vowels at even indices.
#
# @param s [String]
# @return [Integer]
#
# @example
#   count_upper("aBCdEf")  # => 1
#   count_upper("abcdefg") # => 0
#   count_upper("dBBE")    # => 0
def count_upper(s)
  s.each_char.with_index.count { |char, index| index.even? && "AEIOU".include?(char) }
end
