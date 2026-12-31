def check(c, number, expected)
  got = truncate_number(number)
  message = "case #{c}: got #{got.inspect}, expected #{expected.inspect}"
  assert_kind_of(Numeric, got, message)
  tolerance = 1e-06 + 1e-7 * expected.abs
  assert(got == expected || (got - expected).abs <= tolerance, message)
end
