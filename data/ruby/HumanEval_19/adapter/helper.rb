def check(c, numbers, expected)
  got = sort_numbers(numbers)
  assert_equal(expected, got, "case #{c}:")
end
