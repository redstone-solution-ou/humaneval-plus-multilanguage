def check(c, s, expected)
  got = anti_shuffle(s)
  assert_equal(expected, got, "case #{c}:")
end
