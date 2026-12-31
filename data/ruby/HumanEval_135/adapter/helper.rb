def check(c, arr, expected)
  got = can_arrange(arr)
  assert_equal(expected, got, "case #{c}:")
end
