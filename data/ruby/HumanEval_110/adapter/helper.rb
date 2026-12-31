def check(c, lst1, lst2, expected)
  got = exchange(lst1, lst2)
  assert_equal(expected, got, "case #{c}:")
end
