# Returns the integer closest to the number that the string +value+ represents.
# If the number is equidistant from two integers, it is rounded away from zero.
#
# The number is read as a Float (double precision), and the result is the exact
# Integer value of the rounded Float, however large it is.
#
# Rounding away from zero means that if the given number is equidistant from
# two integers, the one to return is the one that is the farthest from zero.
#
# @param value [String] the decimal representation of a number
# @return [Integer] the closest integer
#
# @example
#   closest_integer("10")    # => 10
#   closest_integer("15.3")  # => 15
#   closest_integer("14.5")  # => 15
#   closest_integer("-14.5") # => -15
def closest_integer(value)
  value.to_f.round(half: :up)
end
