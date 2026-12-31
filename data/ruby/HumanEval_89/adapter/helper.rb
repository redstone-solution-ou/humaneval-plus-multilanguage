def check(c, s, expected)
  got = encrypt(s)
  assert_equal(expected, got, "case #{c}:")
end
