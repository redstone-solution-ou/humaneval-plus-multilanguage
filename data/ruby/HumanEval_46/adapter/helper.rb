def check(c, n, expected)
  got = fib4(n)
  assert_equal(expected, got, "case #{c}:")
end
