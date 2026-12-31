# Takes two strings +a+ and +b+ consisting only of 1s and 0s.
# Performs a binary XOR on these inputs and returns the result, also as a string.
#
# @param a [String]
# @param b [String]
# @return [String]
#
# @example
#   string_xor("010", "110") # => "100"
def string_xor(a, b)
  a.chars.take(b.length).zip(b.chars).map { |x, y| x == y ? "0" : "1" }.join
end
