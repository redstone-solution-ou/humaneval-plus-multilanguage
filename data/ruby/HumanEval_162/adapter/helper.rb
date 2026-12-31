def check(c, text, expected)
  got = string_to_md5(text)
  if expected.nil?
    assert_nil(got, "case #{c}:")
  else
    assert_equal(expected, got, "case #{c}:")
  end
end
