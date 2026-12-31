  def check(c, paren_string, expected)
    got = parse_nested_parens(paren_string)
    assert_equal(expected, got, "case #{c}:")
  end
