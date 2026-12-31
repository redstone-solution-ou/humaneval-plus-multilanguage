def check(c, word, expected)
  got = get_closest_vowel(word)
  assert_equal(expected, got, "case #{c}:")
end
