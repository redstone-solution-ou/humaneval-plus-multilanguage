def check(c, operations, expected)
  got = below_zero?(operations)
  assert_equal(expected, got, "case #{c}:")
end
