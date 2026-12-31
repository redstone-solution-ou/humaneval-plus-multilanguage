  def same_value?(got, expected)
    return got == expected unless expected.is_a?(Float)
    return false unless got.is_a?(Integer) || got.is_a?(Float)

    got == expected || (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  end

  def same_list?(got, expected)
    got.is_a?(Array) &&
      got.length == expected.length &&
      got.zip(expected).all? { |g, e| same_value?(g, e) }
  end

  def check(c, numbers, expected)
    got = sort_even(numbers)
    assert(same_list?(got, expected),
           "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end
