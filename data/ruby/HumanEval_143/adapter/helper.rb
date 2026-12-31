  def check(c, sentence, expected)
    got = words_in_sentence(sentence)
    assert_equal(expected, got, "case #{c}:")
  end
