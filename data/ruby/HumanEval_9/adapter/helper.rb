def check(c, numbers, expected)
  got = rolling_max(numbers)
  assert_equal(expected, got, "case #{c}:")
end
