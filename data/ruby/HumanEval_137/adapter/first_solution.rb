# Converts an Integer, a Float, or a String with "." or "," as its decimal
# separator to a Float.
def real_value(value)
  value.is_a?(String) ? value.tr(",", ".").to_f : value.to_f
end

# Compares two values that represent real numbers and returns the larger one,
# unchanged and in its original type.
#
# Each value is an Integer, a Float, or a String that represents a real number.
# Returns nil if the two values are equal.
#
# Note: if a real number is given as a String, its decimal separator may be
# either "." or ",".
#
# @param a [Integer, Float, String]
# @param b [Integer, Float, String]
# @return [Integer, Float, String, nil]
#
# @example
#   compare_one(1, 2.5)     # => 2.5
#   compare_one(1, "2,3")   # => "2,3"
#   compare_one("5,1", "6") # => "6"
#   compare_one("1", 1)     # => nil
def compare_one(a, b)
  x = real_value(a)
  y = real_value(b)
  return nil if x == y

  x > y ? a : b
end
