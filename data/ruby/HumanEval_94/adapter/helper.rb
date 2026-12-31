  def check(c, numbers, expected)
    got = largest_prime_digit_sum(numbers)
    assert_equal(expected, got, "case #{c}:")
  end
