def check(c, s, expected)
  got = decode_shift(s)
  assert(expected == got, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
