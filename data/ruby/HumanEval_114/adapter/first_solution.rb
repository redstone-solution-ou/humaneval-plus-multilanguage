# Given an array of integers +nums+, finds the minimum sum of any non-empty
# sub-array (contiguous elements) of +nums+.
#
# @param nums [Array<Integer>] a non-empty array of integers
# @return [Integer] the minimum sum of a non-empty sub-array
#
# @example
#   min_sub_array_sum([2, 3, 4, 1, 2, 4]) # => 1
#   min_sub_array_sum([-1, -2, -3])       # => -6
def min_sub_array_sum(nums)
  best = current = nums.first
  nums.drop(1).each do |num|
    current = [num, current + num].min
    best = [best, current].min
  end
  best
end
