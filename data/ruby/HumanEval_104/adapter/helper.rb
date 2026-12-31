def check(c, numbers, expected)
  got = unique_digits(numbers)
  assert_equal(expected, got, "case #{c}:")
end
