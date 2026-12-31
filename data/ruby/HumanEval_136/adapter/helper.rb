def check(c, numbers, expected)
  got = largest_smallest_integers(numbers)
  assert_equal(expected, got, "case #{c}:")
end
