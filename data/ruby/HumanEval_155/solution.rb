# Given an integer, returns a two-element array that holds the number of even
# digits and the number of odd digits, respectively.
#
# @param num [Integer]
# @return [Array(Integer, Integer)] the even digit count and the odd digit count
#
# @example
#   even_odd_count(-12) # => [1, 1]
#   even_odd_count(123) # => [1, 2]
def even_odd_count(num)
  num.abs.digits.partition(&:even?).map(&:size)
end
