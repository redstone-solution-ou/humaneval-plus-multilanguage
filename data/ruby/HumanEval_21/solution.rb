# Applies a linear transform to a list of numbers (of at least two elements),
# such that the smallest number becomes 0 and the largest becomes 1.
#
# @param numbers [Array<Float>] the numbers to rescale
# @return [Array<Float>] the rescaled numbers, in the same order
#
# @example
#   rescale_to_unit([1.0, 2.0, 3.0, 4.0, 5.0])
#   # => [0.0, 0.25, 0.5, 0.75, 1.0]
def rescale_to_unit(numbers)
  min, max = numbers.minmax
  range = (max - min).to_f
  numbers.map { |x| (x - min) / range }
end
