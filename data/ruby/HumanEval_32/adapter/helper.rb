  # The value at x of the function with coefficients xs: the terms added left
  # to right, in doubles.
  def evaluate(xs, x)
    total = 0.0
    xs.each_with_index { |coeff, i| total += coeff * x**i }
    total
  end

  # A result x is a root when the residual is small, or when the function
  # changes sign (or is 0) between x - d and x + d, d = 1e-6 * max(1, |x|).
  def check(c, xs, expected)
    got = find_zero(xs.dup)
    message = "case #{c}: got #{got.inspect}, expected a zero such as #{expected.inspect}"
    assert(got.is_a?(Float) || got.is_a?(Integer), message)
    x = got.to_f
    assert(x.finite?, message)
    residual = evaluate(xs, x).abs
    return if residual <= 1e-4

    d = 1e-6 * [1.0, x.abs].max
    lo = evaluate(xs, x - d)
    hi = evaluate(xs, x + d)
    bracket = lo == 0.0 || hi == 0.0 || (lo < 0.0 && hi > 0.0) || (lo > 0.0 && hi < 0.0)
    assert(bracket, "#{message} (residual #{residual})")
  end
