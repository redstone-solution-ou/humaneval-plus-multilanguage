# Returns true if the length of the string is a prime number,
# false otherwise.
#
# @param string [String]
# @return [Boolean]
#
# @example
#   prime_length?("Hello")   # => true
#   prime_length?("abcdcba") # => true
#   prime_length?("kittens") # => true
#   prime_length?("orange")  # => false
def prime_length?(string)
  length = string.length
  return false if length < 2

  (2..Integer.sqrt(length)).none? { |divisor| (length % divisor).zero? }
end
