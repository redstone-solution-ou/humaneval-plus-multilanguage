def check(c, n, expected)
  got = fizz_buzz(n)
  assert_equal(expected, got, "case #{c}:")
end
