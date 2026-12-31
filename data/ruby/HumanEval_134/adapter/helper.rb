  def check(c, txt, expected)
    got = last_char_is_a_letter?(txt)
    assert_equal(expected, got, "case #{c}:")
  end
