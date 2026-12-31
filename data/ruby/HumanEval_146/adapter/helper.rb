def check(c, nums, expected)
  got = special_filter(nums)
  assert_equal(expected, got, "case #{c}:")
end
