def check(c, n, expected)
  got = equal_to_sum_even?(n)
  assert_equal(expected, got, "case #{c}:")
end
