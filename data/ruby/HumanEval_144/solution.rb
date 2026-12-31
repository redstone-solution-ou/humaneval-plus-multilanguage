# Simplifies the expression x * n.
#
# Returns true if x * n evaluates to a whole number and false otherwise.
# Both x and n are string representations of a fraction, in the format
# "<numerator>/<denominator>", where both the numerator and the denominator
# are positive whole numbers.
#
# You can assume that x and n are valid fractions, and that they do not have
# zero as denominator.
#
# @param x [String] the first fraction
# @param n [String] the second fraction
# @return [Boolean] whether x * n is a whole number
#
# @example
#   simplify("1/5", "5/1")   # => true
#   simplify("1/6", "2/1")   # => false
#   simplify("7/10", "10/2") # => false
def simplify(x, n)
  x_num, x_den = x.split("/").map { |part| part.to_i }
  n_num, n_den = n.split("/").map { |part| part.to_i }
  ((x_num * n_num) % (x_den * n_den)).zero?
end
