def check(c, s, expected)
  got = decode_cyclic(s)
  assert_equal(expected, got, "case #{c}:")
end
