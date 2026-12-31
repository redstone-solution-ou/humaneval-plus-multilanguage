  def check(c, words, expected)
    got = find_max(words)
    assert_equal(expected, got, "case #{c}:")
  end
