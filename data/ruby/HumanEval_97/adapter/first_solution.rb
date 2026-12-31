# Returns the product of the unit digits of two integers.
#
# The sign of the integers is ignored: the unit digit of -15 is 5.
# Assume the input is always valid.
#
# @param a [Integer]
# @param b [Integer]
# @return [Integer] the product of the unit digits of +a+ and +b+
#
# @example
#   multiply(148, 412)   # => 16
#   multiply(19, 28)     # => 72
#   multiply(2020, 1851) # => 0
#   multiply(14, -15)    # => 20
def multiply(a, b)
  (a.abs % 10) * (b.abs % 10)
end
