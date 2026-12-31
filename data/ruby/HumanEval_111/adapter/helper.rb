def check(c, letters, expected)
  got = histogram(letters)
  assert(expected == got, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
