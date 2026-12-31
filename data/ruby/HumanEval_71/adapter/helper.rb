  def check(c, side_a, side_b, side_c, expected)
    got = triangle_area(side_a, side_b, side_c)
    if expected.is_a?(Float)
      ok = (got.is_a?(Integer) || got.is_a?(Float)) &&
           (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
      assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
    else
      assert_equal(expected, got, "case #{c}:")
    end
  end
