def check(c, n, expected)
  got = digits(n)
  assert_equal(expected, got, "case #{c}:")
end
