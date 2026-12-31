def check(c, arr, expected)
  got = move_one_ball(arr)
  assert_equal(expected, got, "case #{c}:")
end
