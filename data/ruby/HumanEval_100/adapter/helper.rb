def check(c, n, expected)
  got = make_a_pile(n)
  assert_equal(expected, got, "case #{c}:")
end
