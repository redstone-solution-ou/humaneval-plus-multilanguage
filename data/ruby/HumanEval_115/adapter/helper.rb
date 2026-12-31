def check(c, grid, capacity, expected)
  got = max_fill(grid, capacity)
  assert_equal(expected, got, "case #{c}:")
end
