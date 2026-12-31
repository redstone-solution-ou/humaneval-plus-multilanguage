# Circularly shifts the digits of the integer +x+ to the right by +shift+
# places and returns the result as a string.
#
# If +shift+ is greater than the number of digits, returns the digits reversed.
#
# @param x [Integer] a non-negative integer
# @param shift [Integer] a non-negative number of places
# @return [String]
#
# @example
#   circular_shift(12, 1) # => "21"
#   circular_shift(12, 2) # => "12"
def circular_shift(x, shift)
  digits = x.to_s
  return digits.reverse if shift > digits.length

  split = digits.length - shift
  digits[split..] + digits[0, split]
end
