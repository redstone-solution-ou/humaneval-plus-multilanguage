  def check(c, brackets, expected)
    got = correct_bracketing?(brackets)
    assert_equal(expected, got, "case #{c}:")
  end
