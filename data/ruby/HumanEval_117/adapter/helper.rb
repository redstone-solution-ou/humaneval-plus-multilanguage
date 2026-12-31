def check(c, s, n, expected)
  got = select_words(s, n)
  assert_equal(expected, got, "case #{c}:")
end
