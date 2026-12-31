  def check(c, s, deleted, expected)
    got = reverse_delete(s, deleted)
    assert_equal(expected, got, "case #{c}:")
  end
