  def check(c, numbers, threshold, expected)
    got = has_close_elements(numbers, threshold)
    assert_equal(expected, got, "case #{c}:")
  end
