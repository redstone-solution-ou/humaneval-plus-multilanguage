def check(c, n, m, expected)
  got = rounded_avg(n, m)
  assert_equal(expected, got, "case #{c}:")
end
