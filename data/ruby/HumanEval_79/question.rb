# Converts a non-negative integer to its binary representation.
#
# The result is a string in which each character represents a binary digit
# ('0' or '1'), with the extra characters 'db' at the beginning and at the end
# of the string. The extra characters are there to help with the format.
#
# @param decimal [Integer] the non-negative number to convert, of any size
# @return [String] the binary digits, surrounded by 'db'
#
# @example
#   decimal_to_binary(15) # => "db1111db"
#   decimal_to_binary(32) # => "db100000db"
def decimal_to_binary(decimal)
  raise NotImplementedError
end
