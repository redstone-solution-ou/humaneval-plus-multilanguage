def check(c, string, expected)
  got = strlen(string)
  assert_equal(expected, got, "case #{c}:")
end
