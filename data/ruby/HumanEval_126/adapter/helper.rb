def check(c, lst, expected)
  got = is_sorted(lst)
  assert_equal(expected, got, "case #{c}:")
end
