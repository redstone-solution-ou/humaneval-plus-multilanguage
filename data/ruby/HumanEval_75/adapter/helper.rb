  def check(c, a, expected)
    got = multiply_prime?(a)
    assert_equal(expected, got, "case #{c}:")
  end
