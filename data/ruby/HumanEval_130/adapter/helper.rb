  def close?(got, expected)
    got.is_a?(Numeric) && (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  end

  def check(c, n, expected)
    got = tri(n)
    ok = got.is_a?(Array) &&
         got.length == expected.length &&
         got.zip(expected).all? { |g, e| close?(g, e) }
    assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end
