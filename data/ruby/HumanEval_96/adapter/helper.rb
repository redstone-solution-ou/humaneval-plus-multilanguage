def check(c, n, expected)
  got = count_up_to(n)
  return if got == expected

  flunk("case #{c}: count_up_to(#{n.inspect}) returned #{got.inspect}, expected #{expected.inspect}")
end
