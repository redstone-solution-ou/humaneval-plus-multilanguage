def check(c, a, b, expected)
  got = generate_integers(a, b)
  assert_equal(expected, got, "case #{c}:")
end
