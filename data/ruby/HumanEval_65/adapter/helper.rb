  def check(c, x, shift, expected)
    got = circular_shift(x, shift)
    assert_equal(expected, got, "case #{c}:")
  end
