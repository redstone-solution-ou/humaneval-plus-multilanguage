def check(c, numbers, expected)
  got = count_nums(numbers)
  assert_equal(expected, got, "case #{c}:")
end
