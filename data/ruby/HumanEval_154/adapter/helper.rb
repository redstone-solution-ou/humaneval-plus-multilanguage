  def check(c, a, b, expected)
    got = cycpattern_check(a, b)
    assert_equal(expected, got, "case #{c}:")
  end
