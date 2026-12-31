def check(c, numbers, threshold, expected)
  got = below_threshold?(numbers, threshold)
  assert_equal(expected, got, "case #{c}:")
end
