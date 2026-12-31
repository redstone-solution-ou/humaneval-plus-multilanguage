  def check(c, file_name, expected)
    got = file_name_check(file_name)
    assert_equal(expected, got, "case #{c}:")
  end
