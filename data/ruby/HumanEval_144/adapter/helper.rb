def check(c, x, n, expected)
  got = simplify(x, n)
  assert_equal(expected, got, "case #{c}:")
end
