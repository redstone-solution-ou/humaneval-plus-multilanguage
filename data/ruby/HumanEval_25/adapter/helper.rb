def check(c, n, expected)
  got = factorize(n)
  assert_equal(expected, got, "case #{c}:")
end
