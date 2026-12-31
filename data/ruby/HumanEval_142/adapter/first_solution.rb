# Transforms the entries of an array of integers according to their index and
# returns the sum of the resulting entries.
#
# - An entry whose index is a multiple of 3 is squared.
# - An entry whose index is a multiple of 4 and not a multiple of 3 is cubed.
# - Any other entry is left unchanged.
#
# Indexes start at 0. The sum of an empty array is 0.
#
# @example
#   sum_squares([1, 2, 3])            # => 6
#   sum_squares([])                   # => 0
#   sum_squares([-1, -5, 2, -1, -5])  # => -126
#
# @param numbers [Array<Integer>]
# @return [Integer]
def sum_squares(numbers)
  numbers.each_with_index.sum do |number, index|
    if (index % 3).zero?
      number**2
    elsif (index % 4).zero?
      number**3
    else
      number
    end
  end
end
