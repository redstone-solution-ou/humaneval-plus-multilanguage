# Converts the non-negative integer +x+ to the given numerical base.
#
# Returns the string representation of the number after the conversion.
# The base is less than 10.
#
# @param x [Integer] the number to convert
# @param base [Integer] the target base (from 2 to 9)
# @return [String] the digits of +x+ in base +base+
#
# @example
#   change_base(8, 3) # => "22"
#   change_base(8, 2) # => "1000"
#   change_base(7, 2) # => "111"
def change_base(x, base)
  raise NotImplementedError
end
