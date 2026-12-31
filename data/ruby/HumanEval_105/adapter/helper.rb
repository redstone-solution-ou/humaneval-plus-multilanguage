def check(c, arr, expected)
  got = by_length(arr)
  assert_equal(expected, got, "case #{c}:")
end
