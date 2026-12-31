def check(c, a, b, expected)
  got = multiply(a, b)
  assert_equal(expected, got, "case #{c}:")
end
