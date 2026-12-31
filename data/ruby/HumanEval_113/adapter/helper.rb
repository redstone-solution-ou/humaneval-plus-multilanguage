def check(c, strings, expected)
  got = odd_count(strings)
  assert_equal(expected, got, "case #{c}:")
end
