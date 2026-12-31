# Determines whether it is possible to exchange elements between two arrays of
# integers so that +lst1+ ends up containing only even numbers.
#
# There is no limit on the number of elements exchanged between +lst1+ and
# +lst2+. Returns "YES" if such an exchange is possible, and "NO" otherwise.
#
# You may assume that the input arrays are non-empty.
#
# @param lst1 [Array<Integer>]
# @param lst2 [Array<Integer>]
# @return [String] "YES" or "NO"
#
# @example
#   exchange([1, 2, 3, 4], [1, 2, 3, 4]) # => "YES"
#   exchange([1, 2, 3, 4], [1, 5, 3, 4]) # => "NO"
def exchange(lst1, lst2)
  lst1.count(&:odd?) <= lst2.count(&:even?) ? "YES" : "NO"
end
