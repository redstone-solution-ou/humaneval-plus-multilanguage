def check(c, nums, expected)
  got = min_sub_array_sum(nums)
  assert_equal(expected, got, "case #{c}:")
end
