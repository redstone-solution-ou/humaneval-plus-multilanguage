def check(c, n, expected)
  got = prime?(n)
  assert_equal(expected, got, "case #{c}:")
end
