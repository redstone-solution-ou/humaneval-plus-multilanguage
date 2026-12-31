def check(c, n, expected)
  got = starts_one_ends(n)
  assert(expected.eql?(got), -> { "case #{c}: got #{got.inspect}, expected #{expected.inspect}" })
end
