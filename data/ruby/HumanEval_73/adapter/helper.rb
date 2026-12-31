def check(c, arr, expected)
  got = smallest_change(arr)
  assert_equal(expected, got, "case #{c}:")
end
