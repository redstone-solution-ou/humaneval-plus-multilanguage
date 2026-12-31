def check(c, text, expected)
  got = count_boredoms(text)
  assert_equal(expected, got, "case #{c}:")
end
