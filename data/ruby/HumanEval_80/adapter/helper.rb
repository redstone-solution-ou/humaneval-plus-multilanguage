def check(c, s, expected)
  got = happy?(s)
  assert_equal(expected, got, "case #{c}:")
end
