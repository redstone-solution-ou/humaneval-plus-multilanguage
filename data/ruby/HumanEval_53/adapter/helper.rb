  def check(c, x, y, expected)
    got = add(x, y)
    assert_equal(expected, got, "case #{c}:")
  end
