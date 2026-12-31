def check(c, strings, expected)
  got = concatenate(strings)
  return if expected == got

  flunk("case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
