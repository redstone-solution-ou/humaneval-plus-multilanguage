# Returns the integer closest to the number that the string +value+ represents.
# If the number is equidistant from two integers, it is rounded away from zero.
#
# Rounding away from zero means that if the given number is equidistant from
# two integers, the one to return is the one that is the farthest from zero.
#
# @param value [String] the representation of a number
# @return [Integer] the closest integer
#
# @example
#   closest_integer("10")    # => 10
#   closest_integer("15.3")  # => 15
#   closest_integer("14.5")  # => 15
#   closest_integer("-14.5") # => -15
def closest_integer(value)
  # Exact decimal arithmetic: a Float would lose the low digits of a long number.
  text = value.strip
  text = text.sub(/\A([+-]?)\./, '\10.').sub(/\.(?=\z|[eE])/, "")
  Rational(text).round(half: :up)
end
