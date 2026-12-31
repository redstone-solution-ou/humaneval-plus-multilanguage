def check(c, strings, prefix, expected)
  got = filter_by_prefix(strings, prefix)
  assert_equal(expected, got, "case #{c}:")
end
