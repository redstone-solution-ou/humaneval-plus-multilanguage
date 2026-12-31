def check(c, num, expected)
  got = hex_key(num)
  assert_equal(expected, got, "case #{c}:")
end
