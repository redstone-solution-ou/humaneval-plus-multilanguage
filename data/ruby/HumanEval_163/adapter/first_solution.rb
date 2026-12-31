# Given two positive integers +a+ and +b+, returns the even digits between
# +a+ and +b+ (inclusive), in ascending order. The bounds may be given in
# either order.
#
# @param a [Integer] a positive integer
# @param b [Integer] a positive integer
# @return [Array<Integer>] the even digits between a and b, in ascending order
#
# @example
#   generate_integers(2, 8)   # => [2, 4, 6, 8]
#   generate_integers(8, 2)   # => [2, 4, 6, 8]
#   generate_integers(10, 14) # => []
def generate_integers(a, b)
  low, high = [a, b].minmax
  [2, 4, 6, 8].select { |digit| digit.between?(low, high) }
end
