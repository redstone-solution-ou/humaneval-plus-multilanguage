def check(c, x, y, z, expected)
  got = any_int(x, y, z)
  assert_equal(expected, got, "case #{c}:")
end
