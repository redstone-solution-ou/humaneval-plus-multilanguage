# Returns the area of the triangle with the given side lengths, rounded to
# 2 decimal places, if the three sides form a valid triangle.
# Otherwise returns -1.
#
# Three sides make a valid triangle when the sum of any two sides is greater
# than the third side.
#
# @param a [Integer, Float] length of the first side
# @param b [Integer, Float] length of the second side
# @param c [Integer, Float] length of the third side
# @return [Float, Integer] the rounded area, or -1 if the triangle is invalid
#
# @example
#   triangle_area(3, 4, 5)  # => 6.0
#   triangle_area(1, 2, 10) # => -1
def triangle_area(a, b, c)
  return -1 if a + b <= c || a + c <= b || b + c <= a

  # Heron's formula
  s = (a + b + c) / 2.0
  area = Math.sqrt(s * (s - a) * (s - b) * (s - c))

  # Round the exact value of the double, to avoid errors from scaling by 100.
  area.to_r.round(2, half: :even).to_f
end
