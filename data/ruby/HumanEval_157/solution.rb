# Given the lengths of the three sides of a triangle, returns +true+ if the
# three sides form a right-angled triangle, +false+ otherwise.
#
# A right-angled triangle is a triangle in which one angle is a right angle,
# that is, 90 degrees. The sides may be given in any order.
#
# @param a [Integer, Float] the length of the first side
# @param b [Integer, Float] the length of the second side
# @param c [Integer, Float] the length of the third side
# @return [Boolean] whether the triangle is right-angled
#
# @example
#   right_angle_triangle?(3, 4, 5) # => true
#   right_angle_triangle?(1, 2, 3) # => false
def right_angle_triangle?(a, b, c)
  x, y, hypotenuse = [a, b, c].sort
  x * x + y * y == hypotenuse * hypotenuse
end
