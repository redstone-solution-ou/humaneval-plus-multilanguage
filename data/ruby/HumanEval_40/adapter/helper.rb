def check(c, numbers, expected)
  got = triples_sum_to_zero?(numbers)
  assert_equal(expected, got, "case #{c}:")
end
