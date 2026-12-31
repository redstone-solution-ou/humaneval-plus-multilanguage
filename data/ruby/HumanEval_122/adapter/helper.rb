def check(c, arr, k, expected)
  got = add_elements(arr, k)
  assert_equal(expected, got, "case #{c}:")
end
