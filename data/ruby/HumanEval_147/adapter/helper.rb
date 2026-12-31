  def check(c, n, expected)
    got = get_max_triples(n)
    assert_equal(expected, got, "case #{c}:")
  end
