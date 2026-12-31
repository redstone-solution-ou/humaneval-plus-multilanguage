# Tests if the given string is a palindrome.
#
# @param string [String]
# @return [Boolean]
def palindrome?(string)
  string == string.reverse
end

# Finds the shortest palindrome that begins with the supplied string.
#
# The idea of the algorithm is simple:
# - Find the longest suffix of the supplied string that is a palindrome.
# - Append to the end of the string the reverse of the prefix that comes
#   before the palindromic suffix.
#
# @example
#   make_palindrome("")     # => ""
#   make_palindrome("cat")  # => "catac"
#   make_palindrome("cata") # => "catac"
#
# @param string [String]
# @return [String]
def make_palindrome(string)
  prefix_length = (0..string.length).find { |i| palindrome?(string[i..]) }
  string + string[0, prefix_length].reverse
end
