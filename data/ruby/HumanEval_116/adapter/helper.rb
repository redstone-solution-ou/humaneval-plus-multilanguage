def check(c, arr, expected)
  got = sort_array(arr)
  assert_equal(expected, got, "case #{c}:")
end
