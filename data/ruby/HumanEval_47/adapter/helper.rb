def check(c, numbers, expected)
  got = median(numbers)
  ok =
    if expected.is_a?(Float)
      (got.is_a?(Integer) || got.is_a?(Float)) &&
        (got == expected || (got - expected).abs <= 1e-06 + 1e-7 * expected.abs)
    else
      got == expected
    end
  assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
