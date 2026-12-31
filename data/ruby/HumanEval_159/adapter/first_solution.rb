# You're a hungry rabbit, and you have already eaten a certain number of
# carrots, but now you need to eat more carrots to complete the day's meals.
#
# Return an array of two integers:
# [total number of carrots eaten after your meals,
#  number of carrots left after your meals]
#
# If there are not enough remaining carrots, you will eat all the remaining
# carrots, but will still be hungry.
#
# Constraints:
# * 0 <= number <= 1000
# * 0 <= need <= 1000
# * 0 <= remaining <= 1000
#
# Have fun :)
#
# @param number [Integer] the number of carrots that you have already eaten
# @param need [Integer] the number of carrots that you need to eat
# @param remaining [Integer] the number of carrots that remain in stock
# @return [Array<Integer>] the total number eaten and the number left
#
# @example
#   eat(5, 6, 10)  # => [11, 4]
#   eat(4, 8, 9)   # => [12, 1]
#   eat(1, 10, 10) # => [11, 0]
#   eat(2, 11, 5)  # => [7, 0]
def eat(number, need, remaining)
  eaten = [need, remaining].min
  [number + eaten, remaining - eaten]
end
