# frozen_string_literal: true

# Counts the hexadecimal digits of +num+ that are prime numbers.
#
# A prime number (or a prime) is a natural number greater than 1 that is not
# a product of two smaller natural numbers: 2, 3, 5, 7, 11, 13, 17, ...
#
# The hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F,
# so the digits to count are 2, 3, 5, 7, B (decimal 11) and D (decimal 13).
#
# The input is always a valid hexadecimal number or an empty string, and the
# letters A, B, C, D, E, F are always uppercase.
#
# @param num [String] a hexadecimal number, or an empty string
# @return [Integer] the number of prime hexadecimal digits in +num+
#
# @example
#   hex_key("AB")               # => 1
#   hex_key("1077E")            # => 2
#   hex_key("ABED1A33")         # => 4
#   hex_key("123456789ABCDEF0") # => 6
#   hex_key("2020")             # => 2
def hex_key(num)
  raise NotImplementedError
end
