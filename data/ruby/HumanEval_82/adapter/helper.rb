def check(c, string, expected)
  got = prime_length?(string)
  assert_equal(expected, got, "case #{c}:")
end
