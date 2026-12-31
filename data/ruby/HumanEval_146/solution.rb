# Returns the number of elements of +nums+ that are greater than 10 and whose
# first and last digits are both odd (1, 3, 5, 7, 9).
#
# @param nums [Array<Integer>]
# @return [Integer]
#
# @example
#   special_filter([15, -73, 14, -15])          # => 1
#   special_filter([33, -2, -3, 45, 21, 109])   # => 2
def special_filter(nums)
  nums.count do |n|
    n > 10 && n.odd? && n.digits.last.odd?
  end
end
