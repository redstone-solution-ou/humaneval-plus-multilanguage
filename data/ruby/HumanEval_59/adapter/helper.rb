def check(c, n, expected)
  got = largest_prime_factor(n)
  assert_equal(expected, got, "case #{c}:")
end
