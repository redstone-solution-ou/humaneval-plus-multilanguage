def check(c, paren_string, expected)
  got = separate_paren_groups(paren_string)
  assert_equal(expected, got, "case #{c}:")
end
