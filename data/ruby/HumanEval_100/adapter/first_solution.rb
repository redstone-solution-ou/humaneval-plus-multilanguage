# Given a positive integer +n+, you have to make a pile of +n+ levels of stones.
# The first level has +n+ stones.
# The number of stones in the next level is:
# - the next odd number if +n+ is odd.
# - the next even number if +n+ is even.
#
# Returns the number of stones in each level as an array, where the element at
# index +i+ is the number of stones in level +i + 1+.
#
# @param n [Integer] the number of levels, a positive integer
# @return [Array<Integer>] the number of stones in each level
#
# @example
#   make_a_pile(3) # => [3, 5, 7]
def make_a_pile(n)
  Array.new(n) { |i| n + 2 * i }
end
