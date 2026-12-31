# Evaluates the polynomial with coefficients +xs+ at the point +x+.
#
# Returns xs[0] + xs[1] * x + xs[2] * x**2 + ... + xs[n] * x**n
#
# @param xs [Array<Integer>] the coefficients, from the lowest degree up
# @param x [Float]
# @return [Float]
def poly(xs, x)
  xs.each_with_index.sum { |coeff, i| coeff * x.to_f**i }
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
  # Widen the interval until the polynomial changes sign on it.
  low = -1.0
  high = 1.0
  while poly(xs, low) * poly(xs, high) > 0
    low *= 2.0
    high *= 2.0
  end

  # Bisect down to adjacent floats, and keep the point with the smallest residual.
  best = [low, high].min_by { |x| poly(xs, x).abs }
  best_residual = poly(xs, best).abs
  low_value = poly(xs, low)

  until best_residual.zero?
    mid = (low + high) / 2.0
    break if mid == low || mid == high

    value = poly(xs, mid)
    if value.abs < best_residual
      best = mid
      best_residual = value.abs
    end

    if value * low_value > 0
      low = mid
      low_value = value
    else
      high = mid
    end
  end

  best
end
