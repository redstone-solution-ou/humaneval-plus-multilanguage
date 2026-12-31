def check(c, text, expected)
  got = fix_spaces(text)
  assert(expected == got, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
