  def check(c, string, expected)
    got = make_palindrome(string)
    assert_equal(expected, got, "case #{c}:")
  end
