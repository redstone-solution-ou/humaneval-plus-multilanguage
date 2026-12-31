def check(c, numbers, expected)
  got = add(numbers)
  assert_equal(expected, got, "case #{c}:")
end
