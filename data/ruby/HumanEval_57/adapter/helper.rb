def check(c, numbers, expected)
  got = monotonic?(numbers)
  assert_equal(expected, got, "case #{c}:")
end
