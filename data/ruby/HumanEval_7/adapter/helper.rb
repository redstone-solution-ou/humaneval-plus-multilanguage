def check(c, strings, substring, expected)
  got = filter_by_substring(strings, substring)
  assert_equal(expected, got, "case #{c}:")
end
