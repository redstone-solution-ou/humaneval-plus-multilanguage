def check(c, a, b, expected)
  got = string_xor(a, b)
  assert_equal(expected, got, "case #{c}:")
end
