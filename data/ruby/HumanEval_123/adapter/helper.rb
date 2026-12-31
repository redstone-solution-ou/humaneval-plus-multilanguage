def check(c, n, expected)
  got = get_odd_collatz(n)
  assert_equal(expected, got, "case #{c}:")
end
