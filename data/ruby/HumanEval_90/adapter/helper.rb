def check(c, numbers, expected)
  got = next_smallest(numbers)
  assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
