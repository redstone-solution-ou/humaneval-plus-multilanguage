def check(c, nums, expected)
  got = order_by_points(nums)
  assert_equal(expected, got, "case #{c}:")
end
