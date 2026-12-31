  def check(c, string, expected)
    got = count_distinct_characters(string)
    assert_equal(expected, got, "case #{c}:")
  end
