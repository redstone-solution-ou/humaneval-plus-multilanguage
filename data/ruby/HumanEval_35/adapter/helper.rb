def check(c, numbers, expected)
  got = max_element(numbers)
  if expected.is_a?(Float)
    ok = got.is_a?(Numeric) &&
         (got == expected || (got - expected).abs <= 1e-06 + 1e-7 * expected.abs)
    assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  else
    assert_equal(expected, got, "case #{c}:")
  end
end
