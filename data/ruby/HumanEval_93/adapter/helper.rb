  def check(c, message, expected)
    got = encode(message)
    assert_equal(expected, got, "case #{c}:")
  end
