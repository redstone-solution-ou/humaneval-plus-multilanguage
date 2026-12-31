  def check(c, n, expected)
    got = cube?(n)
    assert_equal(expected, got, "case #{c}:")
  end
