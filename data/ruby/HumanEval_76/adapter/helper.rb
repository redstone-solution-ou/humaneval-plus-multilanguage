def check(c, x, n, expected)
  got = simple_power?(x, n)
  assert_equal(expected, got, "case #{c}:")
end
