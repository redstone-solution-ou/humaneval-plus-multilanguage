def check(c, number, expected)
  got = int_to_mini_roman(number)
  assert_equal(expected, got, "case #{c}:")
end
