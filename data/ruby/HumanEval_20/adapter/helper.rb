  def close?(got, expected)
    return false unless got.is_a?(Numeric)

    got == expected || (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  end

  def check(c, numbers, expected)
    got = find_closest_elements(numbers)
    ok = got.is_a?(Array) &&
         got.length == expected.length &&
         got.zip(expected).all? { |g, e| close?(g, e) }
    flunk("case #{c}: got #{got.inspect}, expected #{expected.inspect}") unless ok
    pass
  end
