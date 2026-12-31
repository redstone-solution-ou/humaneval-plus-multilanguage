def check(c, array, expected)
  got = sort_array(array)
  assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
