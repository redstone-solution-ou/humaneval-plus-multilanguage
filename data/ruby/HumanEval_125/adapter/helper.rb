def check(c, txt, expected)
  got = split_words(txt)
  assert(got == expected, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
