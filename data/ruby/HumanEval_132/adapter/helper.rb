def check(c, string, expected)
  got = nested?(string)
  assert_equal(expected, got, "case #{c}:")
end
