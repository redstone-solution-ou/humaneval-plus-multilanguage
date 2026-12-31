def check(c, n, expected)
  got = special_factorial(n)
  return if got.is_a?(Integer) && got == expected

  flunk("case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
