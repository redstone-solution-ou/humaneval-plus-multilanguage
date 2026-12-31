  def check(c, class_name, extensions, expected)
    got = strongest_extension(class_name, extensions)
    assert_equal(expected, got, "case #{c}:")
  end
