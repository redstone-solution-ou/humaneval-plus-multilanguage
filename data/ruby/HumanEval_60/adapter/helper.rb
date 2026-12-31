def check(c, n, expected)
  got = sum_to_n(n)
  assert_equal(expected, got, "case #{c}:")
end
