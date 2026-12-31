  def close?(got, expected)
    return true if got == expected
    return false unless got.is_a?(Numeric) && expected.is_a?(Float)

    (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  end

  def check(c, coefficients, expected)
    got = derivative(coefficients)
    ok = got.is_a?(Array) &&
         got.length == expected.length &&
         got.zip(expected).all? { |g, e| close?(g, e) }
    assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end
