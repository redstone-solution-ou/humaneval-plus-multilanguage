def check(c, n, expected)
  got = largest_divisor(n)
  assert_equal(expected, got, "case #{c}:")
end
