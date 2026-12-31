def check(c, number, need, remaining, expected)
  got = eat(number, need, remaining)
  assert_equal(expected, got, "case #{c}:")
end
