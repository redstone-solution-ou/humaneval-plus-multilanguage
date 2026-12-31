def check(c, string, expected)
  got = flip_case(string)
  assert_equal(expected, got, "case #{c}:")
end
