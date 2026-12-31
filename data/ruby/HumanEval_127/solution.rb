# Returns true if n is a prime number.
def prime_length?(n)
  return false if n < 2
  return true if n < 4
  return false if n.even?

  3.step(Integer.sqrt(n), 2).none? { |d| (n % d).zero? }
end

# You are given two closed intervals, each one a two-element array of integers
# <tt>[first, last]</tt>, for example <tt>[1, 2]</tt>. Closed means that the
# interval includes both its start and its end. For each given interval, it is
# assumed that its start is less than or equal to its end.
#
# Determine whether the length of the intersection of these two intervals is a
# prime number.
#
# For example, the intersection of the intervals <tt>[1, 3]</tt> and
# <tt>[2, 4]</tt> is <tt>[2, 3]</tt>. Its length is 1, which is not a prime
# number.
#
# Return "YES" if the length of the intersection is a prime number, and "NO"
# otherwise. If the two intervals don't intersect, return "NO".
#
# @param interval1 [Array(Integer, Integer)] the first interval
# @param interval2 [Array(Integer, Integer)] the second interval
# @return [String] "YES" or "NO"
#
# @example
#   intersection([1, 2], [2, 3])    # => "NO"
#   intersection([-1, 1], [0, 4])   # => "NO"
#   intersection([-3, -1], [-5, 5]) # => "YES"
def intersection(interval1, interval2)
  first = [interval1[0], interval2[0]].max
  last = [interval1[1], interval2[1]].min
  prime_length?(last - first) ? "YES" : "NO"
end
