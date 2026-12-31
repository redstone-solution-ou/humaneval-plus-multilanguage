def check(c, arr, expected)
  got = pluck(arr)
  assert_equal(expected, got, "case #{c}:")
end
