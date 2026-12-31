def check(c, n, expected)
  got = even_odd_palindrome(n)
  assert_equal(expected, got, "case #{c}:")
end
