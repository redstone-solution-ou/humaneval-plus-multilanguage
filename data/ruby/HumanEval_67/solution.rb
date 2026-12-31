# In this task, you are given a string that represents the number of apples and
# oranges in a basket of fruit. The basket contains apples, oranges, and mangoes.
# Given the string that describes the number of apples and oranges, and an
# integer that represents the total number of fruits in the basket, return the
# number of mangoes in the basket.
#
# @param s [String] the description of the number of apples and oranges
# @param n [Integer] the total number of fruits in the basket
# @return [Integer] the number of mangoes in the basket
#
# @example
#   fruit_distribution("5 apples and 6 oranges", 19)    # => 8  (19 - 5 - 6)
#   fruit_distribution("0 apples and 1 oranges", 3)     # => 2  (3 - 0 - 1)
#   fruit_distribution("2 apples and 3 oranges", 100)   # => 95 (100 - 2 - 3)
#   fruit_distribution("100 apples and 1 oranges", 120) # => 19 (120 - 100 - 1)
def fruit_distribution(s, n)
  n - s.scan(/\d+/).sum(&:to_i)
end
