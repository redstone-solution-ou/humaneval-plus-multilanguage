# Returns true if the object +q+ will fly, and false otherwise.
#
# The object +q+ will fly if it is balanced (it is a palindromic array) and
# the sum of its elements is less than or equal to the maximum possible
# weight +w+.
#
# @param q [Array<Integer, Float>] the elements of the object
# @param w [Integer] the maximum possible weight
# @return [Boolean] whether the object will fly
#
# @example
#   will_it_fly?([1, 2], 5) # => false
#   # 1+2 is less than the maximum possible weight, but it's unbalanced.
#
#   will_it_fly?([3, 2, 3], 1) # => false
#   # It's balanced, but 3+2+3 is more than the maximum possible weight.
#
#   will_it_fly?([3, 2, 3], 9) # => true
#   # 3+2+3 is less than the maximum possible weight, and it's balanced.
#
#   will_it_fly?([3], 5) # => true
#   # 3 is less than the maximum possible weight, and it's balanced.
def will_it_fly?(q, w)
  q == q.reverse && q.sum <= w
end
