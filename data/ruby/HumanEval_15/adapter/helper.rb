  def check(c, n, expected)
    got = string_sequence(n)
    return if got == expected

    flunk("case #{c}: string_sequence(#{n.inspect}) returned #{got.inspect}, expected #{expected.inspect}")
  end
