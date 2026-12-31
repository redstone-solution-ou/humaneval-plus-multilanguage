  def check(c, grid, k, expected)
    got = min_path(grid, k)
    assert_equal(expected, got, "case #{c}:")
  end
