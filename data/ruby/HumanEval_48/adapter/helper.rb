def check(c, text, expected)
  got = palindrome?(text)
  assert_equal(expected, got, "case #{c}:")
end
