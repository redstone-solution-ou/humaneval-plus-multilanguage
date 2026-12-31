def check(c, strings, expected)
  got = longest(strings)
  assert(expected == got, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
