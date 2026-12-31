  def check(c, numbers, expected)
    got = double_the_difference(numbers)
    assert_equal(expected, got, "case #{c}:")
  end
