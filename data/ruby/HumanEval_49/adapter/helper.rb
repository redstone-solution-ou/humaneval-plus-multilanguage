  def check(c, n, p, expected)
    got = modp(n, p)
    assert_equal(expected, got, "case #{c}:")
  end
