def check(c, x, base, expected)
  got = change_base(x, base)
  assert_equal(expected, got, "case #{c}:")
end
