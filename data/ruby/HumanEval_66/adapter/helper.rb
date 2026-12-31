  def check(c, s, expected)
    got = digit_sum(s)
    assert_equal(expected, got, "case #{c}:")
  end
