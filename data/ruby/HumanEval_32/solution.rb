# Evaluates the polynomial with coefficients +xs+ at the point +x+.
#
# Returns xs[0] + xs[1] * x + xs[2] * x**2 + ... + xs[n] * x**n
#
# @param xs [Array<Integer>] the coefficients, from the lowest degree up
# @param x [Float]
# @return [Float]
def poly(xs, x)
  # The terms are added left to right (Enumerable#sum would compensate the sum).
  xs.each_with_index.inject(0.0) { |total, (coeff, i)| total + coeff * x.to_f**i }
end

# Finds a zero of a polynomial: a value x such that poly(xs, x) is 0
# (up to a small numerical error).
#
# +xs+ holds the coefficients of the polynomial, from the lowest degree up.
# Only one zero is returned, even if there are many.
# +xs+ always has an even number of coefficients and its last coefficient
# (the one of the highest degree) is not zero, which guarantees a solution.
#
# @example f(x) = 1 + 2x
#   find_zero([1, 2]).round(2) # => -0.5
#
# @example (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
#   find_zero([-6, 11, -6, 1]).round(2) # => 1.0
#
# @param xs [Array<Integer>] the coefficients
# @return [Float] a zero of the polynomial
def find_zero(xs)
  # Newton's method from 0, with the coefficients of the derivative.
  dxs = (1...xs.length).map { |i| xs[i] * i }
  x = 0.0
  1000.times do
    fx = poly(xs, x)
    break if fx.abs < 1e-5

    x -= fx / poly(dxs, x)
  end
  x
end
