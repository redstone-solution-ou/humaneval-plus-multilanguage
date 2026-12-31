def check(c, num, expected)
  got = even_odd_count(num)
  assert_equal(expected, got, "case #{c}:")
end
