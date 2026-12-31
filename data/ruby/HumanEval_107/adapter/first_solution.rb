# Given a positive integer n, returns a two-element array with the number of
# even and odd integer palindromes that fall within the range 1..n (inclusive).
#
# Example 1:
#
#   even_odd_palindrome(3) # => [1, 2]
#
#   The integer palindromes are 1, 2, 3. One of them is even, and two of them
#   are odd.
#
# Example 2:
#
#   even_odd_palindrome(12) # => [4, 6]
#
#   The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
#   even, and six of them are odd.
#
# Notes:
#   1. 1 <= n <= 10**3
#   2. The returned array has the number of even and odd integer palindromes,
#      in that order.
#
# @param n [Integer]
# @return [Array(Integer, Integer)]
def even_odd_palindrome(n)
  palindromes = (1..n).select { |i| i.to_s == i.to_s.reverse }
  even = palindromes.count(&:even?)
  [even, palindromes.size - even]
end
