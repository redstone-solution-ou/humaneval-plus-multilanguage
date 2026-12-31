def check(c, numbers, expected)
  got = get_positive(numbers)
  assert(same_list?(got, expected), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end

def same_list?(got, expected)
  got.is_a?(Array) &&
    got.length == expected.length &&
    got.zip(expected).all? { |g, e| same_number?(g, e) }
end

def same_number?(got, expected)
  return false unless got.is_a?(Integer) || got.is_a?(Float)
  return true if got == expected

  expected.is_a?(Float) && (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
end
