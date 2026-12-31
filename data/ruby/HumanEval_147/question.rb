# Given a positive integer +n+, consider the integer array +a+ of length +n+
# where, for each i (1 ≤ i ≤ n), the value of a[i] is i * i - i + 1
# (the positions i are counted from 1).
#
# Returns the number of triples (a[i], a[j], a[k]) with i < j < k
# such that a[i] + a[j] + a[k] is a multiple of 3.
#
# @param n [Integer] the length of the array, a positive integer
# @return [Integer] the number of valid triples
#
# @example
#   get_max_triples(5) # => 1
#   # a = [1, 3, 7, 13, 21]
#   # The only valid triple is (1, 7, 13).
def get_max_triples(n)
  raise NotImplementedError
end
