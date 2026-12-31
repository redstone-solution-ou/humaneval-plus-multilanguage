def check(c, arr, k, expected)
  got = maximum(arr, k)
  assert_equal(expected, got, "case #{c}:")
end
