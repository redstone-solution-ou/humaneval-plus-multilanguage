def check(c, s, expected)
  got = solve(s)
  assert_equal(expected, got, "case #{c}:")
end
