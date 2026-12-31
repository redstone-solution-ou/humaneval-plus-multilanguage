def check(c, rows, x, expected)
  got = get_row(rows, x)
  assert(expected == got, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end
