def check(c, s, expected)
  got = words_string(s)
  assert_equal(expected, got, "case #{c}:")
end
