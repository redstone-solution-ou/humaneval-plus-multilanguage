def check(c, numbers, expected)
  got = sum_squares(numbers)
  assert_equal(expected, got, "case #{c}:")
end
