  def check(c, hash, expected)
    got = check_dict_case(hash)
    assert_equal(expected, got, "case #{c}:")
  end
