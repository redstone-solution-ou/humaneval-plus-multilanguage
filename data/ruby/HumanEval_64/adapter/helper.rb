def check(c, s, expected)
  got = vowels_count(s)
  assert_equal(expected, got, "case #{c}:")
end
