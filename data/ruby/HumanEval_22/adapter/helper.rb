def check(c, values, expected)
  got = filter_integers(values)
  # eql? is strict about types: 1 and 1.0 are different values.
  assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
