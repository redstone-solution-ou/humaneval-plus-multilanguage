# Accepts an array of strings, deletes the strings that have odd lengths
# from it, and returns the resulting array in sorted order.
#
# The array is always an array of strings and never an array of numbers,
# and it may contain duplicates.
# The result is sorted in ascending order by the length of each word.
# If two words have the same length, they are sorted alphabetically.
# The argument itself is not modified.
#
# @param lst [Array<String>] the words to filter and sort
# @return [Array<String>] the words of even length, in sorted order
#
# @example
#   sorted_list_sum(["aa", "a", "aaa"])       # => ["aa"]
#   sorted_list_sum(["ab", "a", "aaa", "cd"]) # => ["ab", "cd"]
def sorted_list_sum(lst)
  lst.select { |word| word.length.even? }
     .sort_by { |word| [word.length, word] }
end
