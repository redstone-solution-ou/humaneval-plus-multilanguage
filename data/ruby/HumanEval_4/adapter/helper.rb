def check(c, numbers, expected)
  got = mean_absolute_deviation(numbers)
  message = "case #{c}: got #{got.inspect}, expected #{expected.inspect}"
  assert_kind_of(Numeric, got, message)
  ok = got == expected || (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  assert(ok, message)
end
