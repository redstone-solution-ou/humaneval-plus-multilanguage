# Returns the derivative of a polynomial, in the same form as the input.
#
# +coefficients+ is an array of numbers (Integer or Float) that represents the
# polynomial
#   coefficients[0] + coefficients[1] * x + coefficients[2] * x**2 + ...
#
#   derivative([3, 1, 2, 4, 5]) # => [1, 4, 12, 20]
#   derivative([1, 2, 3])       # => [2, 6]
def derivative(coefficients)
  coefficients.each_with_index.map { |coefficient, power| coefficient * power }.drop(1)
end
