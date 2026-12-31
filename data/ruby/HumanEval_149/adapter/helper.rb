def check(c, lst, expected)
  got = sorted_list_sum(lst)
  assert_equal(expected, got, "case #{c}:")
end
