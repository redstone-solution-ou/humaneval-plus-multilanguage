# A positive floating-point number can be decomposed into an integer part
# (the largest integer not greater than the number) and a decimal part
# (the leftover part, always smaller than 1).
#
# Returns the decimal part of the number.
#
# @param number [Float] a positive number
# @return [Float] the decimal part of +number+
#
# @example
#   truncate_number(3.5) # => 0.5
def truncate_number(number)
  raise NotImplementedError
end
