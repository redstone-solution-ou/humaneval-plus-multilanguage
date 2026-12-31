def check(c, n, expected)
  got = solve(n)
  assert_equal(expected, got, "case #{c}:")
end
