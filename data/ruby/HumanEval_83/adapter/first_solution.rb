# Given a positive integer n, return the count of the n-digit positive
# integers that start or end with 1.
#
# @param n [Integer] the number of digits, a positive integer
# @return [Integer] the count of these integers
def starts_one_ends(n)
  return 1 if n == 1

  # Start with 1: 10 * 10**(n - 2). End with 1: 9 * 10**(n - 2).
  # Both: 10**(n - 2), which is counted twice.
  18 * 10**(n - 2)
end
