def check(c, numbers, expected)
  got = prod_signs(numbers)
  assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
