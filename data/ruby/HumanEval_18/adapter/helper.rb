  def check(c, string, substring, expected)
    got = how_many_times(string, substring)
    assert_equal(expected, got, "case #{c}:")
  end
