def check(c, string, expected)
  got = all_prefixes(string)
  assert_equal(expected, got, "case #{c}:")
end
