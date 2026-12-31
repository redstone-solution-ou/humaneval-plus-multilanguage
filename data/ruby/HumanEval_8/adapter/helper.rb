def check(c, numbers, expected)
  got = sum_product(numbers)
  assert_equal(expected, got, "case #{c}:")
end
