  def same_value?(expected, got)
    return false unless got.class == expected.class
    return true if got == expected
    return false unless expected.is_a?(Float)
    return got.nan? if expected.nan?
    return false unless expected.finite? && got.finite?

    (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  end

  def check(c, a, b, expected)
    got = compare_one(a, b)
    assert(same_value?(expected, got),
           "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end
