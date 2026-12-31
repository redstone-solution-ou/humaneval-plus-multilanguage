def check(c, numbers, delimiter, expected)
  got = intersperse(numbers, delimiter)
  assert_equal(expected, got, "case #{c}:")
end
