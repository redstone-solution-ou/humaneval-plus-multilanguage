# Checks whether the string +s+ is happy.
#
# A string is happy if its length is at least 3 and every 3 consecutive
# characters are distinct.
#
# @param s [String] the string to check
# @return [Boolean] true if the string is happy, false otherwise
#
# @example
#   happy?("a")    # => false
#   happy?("aa")   # => false
#   happy?("abcd") # => true
#   happy?("aabb") # => false
#   happy?("adb")  # => true
#   happy?("xyy")  # => false
def happy?(s)
  return false if s.length < 3

  s.each_char.each_cons(3).all? { |a, b, c| a != b && b != c && a != c }
end
