def check(c, value, expected)
  got = closest_integer(value)
  assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
