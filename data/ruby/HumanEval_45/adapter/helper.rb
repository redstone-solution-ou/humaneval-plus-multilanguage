  def close?(got, expected)
    return false unless got.is_a?(Integer) || got.is_a?(Float)
    return got.to_f.nan? if expected.nan?
    return got == expected if expected.infinite?

    (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  end

  def check(c, base, height, expected)
    got = triangle_area(base, height)
    assert(close?(got, expected), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end
