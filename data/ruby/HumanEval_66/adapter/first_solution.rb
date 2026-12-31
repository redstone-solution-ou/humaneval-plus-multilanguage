# Returns the sum of the ASCII codes of the uppercase characters in a string.
#
# Characters that are not uppercase are ignored.
#
# @param s [String] the input string
# @return [Integer] the sum of the codes of the uppercase characters only
#
# @example
#   digit_sum("")        # => 0
#   digit_sum("abAB")    # => 131
#   digit_sum("abcCd")   # => 67
#   digit_sum("helloE")  # => 69
#   digit_sum("woArBld") # => 131
#   digit_sum("aAaaaXa") # => 153
def digit_sum(s)
  s.scan(/[[:upper:]]/).sum(&:ord)
end
