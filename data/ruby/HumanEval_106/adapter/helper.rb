  def check(c, n, expected)
    got = f(n)
    assert_equal(expected, got, "case #{c}:")
  end
