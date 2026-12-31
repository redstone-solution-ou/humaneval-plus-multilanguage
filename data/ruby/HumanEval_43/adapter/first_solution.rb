# Returns true if two distinct elements of the list (elements at different
# positions) sum to zero, and false otherwise.
#
# @param numbers [Array<Integer>] the list of integers
# @return [Boolean]
#
# @example
#   pairs_sum_to_zero?([1, 3, 5, 0])         # => false
#   pairs_sum_to_zero?([1, 3, -2, 1])        # => false
#   pairs_sum_to_zero?([1, 2, 3, 7])         # => false
#   pairs_sum_to_zero?([2, 4, -5, 3, 5, 7])  # => true
#   pairs_sum_to_zero?([1])                  # => false
def pairs_sum_to_zero?(numbers)
  seen = Set.new
  numbers.each do |number|
    return true if seen.include?(-number)

    seen.add(number)
  end
  false
end
