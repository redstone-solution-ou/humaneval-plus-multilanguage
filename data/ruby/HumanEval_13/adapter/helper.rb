def check(c, a, b, expected)
  got = greatest_common_divisor(a, b)
  assert_equal(expected, got, "case #{c}:")
end
