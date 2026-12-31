def check(c, lst, expected)
  got = search(lst)
  assert_equal(expected, got, "case #{c}:")
end
