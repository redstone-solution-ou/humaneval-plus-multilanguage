def check(c, l1, l2, expected)
  got = common(l1, l2)
  assert_equal(expected, got, "case #{c}:")
end
