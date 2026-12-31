def check(c, lst1, lst2, expected)
  got = total_match(lst1, lst2)
  assert_equal(expected, got, "case #{c}:")
end
