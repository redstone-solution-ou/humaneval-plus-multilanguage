def check(c, s0, s1, expected)
  got = same_chars(s0, s1)
  assert_equal(expected, got, "case #{c}:")
end
