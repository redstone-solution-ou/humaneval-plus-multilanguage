def check(c, n, x, y, expected)
  got = x_or_y(n, x, y)
  assert_equal(expected, got, "case #{c}:")
end
