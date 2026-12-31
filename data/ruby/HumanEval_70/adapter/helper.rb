def check(c, list, expected)
  got = strange_sort_list(list)
  assert_equal(expected, got, "case #{c}:")
end
