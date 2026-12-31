def check(c, n, expected)
  got = fibfib(n)
  assert_equal(expected, got, "case #{c}:")
end
