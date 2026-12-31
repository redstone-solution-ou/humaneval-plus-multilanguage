def check(c, s, expected)
  got = count_upper(s)
  assert_equal(expected, got, "case #{c}:")
end
