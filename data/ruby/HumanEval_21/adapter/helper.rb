def check(c, numbers, expected)
  got = rescale_to_unit(numbers)
  message = "case #{c}: got #{got.inspect}, expected #{expected.inspect}"
  assert(close_list?(got, expected), message)
end

def close_list?(got, expected)
  got.is_a?(Array) &&
    got.length == expected.length &&
    got.zip(expected).all? { |g, e| close?(g, e) }
end

def close?(got, expected)
  return false unless got.is_a?(Integer) || got.is_a?(Float)
  return true if got == expected
  return got.to_f.nan? if expected.nan?
  return false if expected.infinite?

  (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
end
