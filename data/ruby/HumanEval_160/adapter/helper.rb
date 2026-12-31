def check(c, operator, operand, expected)
  got = do_algebra(operator, operand)
  assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
