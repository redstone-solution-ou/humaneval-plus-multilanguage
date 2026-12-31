def check(c, interval1, interval2, expected)
  got = intersection(interval1, interval2)
  assert_equal(expected, got, "case #{c}:")
end
