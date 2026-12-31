def check(c, n, expected)
  got = prime_fib(n)
  assert_equal(expected, got, "case #{c}:")
end
