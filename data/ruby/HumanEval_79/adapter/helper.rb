def check(c, decimal, expected)
  got = decimal_to_binary(decimal)
  assert_equal(expected, got, "case #{c}:")
end
