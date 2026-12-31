def check(c, numbers, expected)
  got = remove_duplicates(numbers)
  assert_equal(expected, got, "case #{c}:")
end
