def check(c, x, y, expected)
  got = choose_num(x, y)
  assert_equal(expected, got, "case #{c}:")
end
