def check(c, s, n, expected)
  got = fruit_distribution(s, n)
  assert_equal(expected, got, "case #{c}:")
end
