def check(c, date, expected)
  got = valid_date?(date)
  assert_equal(expected, got, "case #{c}:")
end
