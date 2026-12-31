def check(c, text, expected)
  got = remove_vowels(text)
  assert_equal(expected, got, "case #{c}:")
end
