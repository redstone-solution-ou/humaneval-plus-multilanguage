  def check(c, strings, expected)
    got = match_parens(strings)
    assert_equal(expected, got, "case #{c}:")
  end
