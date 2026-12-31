# For a given list of input numbers, calculate the Mean Absolute Deviation
# around the mean of this dataset.
# Mean Absolute Deviation is the average absolute difference between each
# element and a centerpoint (the mean in this case):
#
#   MAD = average | x - x_mean |
#
# @example
#   mean_absolute_deviation([1.0, 2.0, 3.0, 4.0]) # => 1.0
#
# @param numbers [Array<Float>]
# @return [Float]
def mean_absolute_deviation(numbers)
  mean = numbers.sum(0.0) / numbers.length
  numbers.sum(0.0) { |x| (x - mean).abs } / numbers.length
end
