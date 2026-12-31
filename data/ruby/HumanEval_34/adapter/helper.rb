def check(c, list, expected)
  got = unique(list)
  ok = got.is_a?(Array) &&
       got.size == expected.size &&
       got.zip(expected).all? { |g, e| same_value?(g, e) }
  assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
end

def same_value?(got, expected)
  return got == expected unless expected.is_a?(Float)
  return false unless got.is_a?(Integer) || got.is_a?(Float)
  return got.is_a?(Float) && got.nan? if expected.nan?
  return got == expected if expected.infinite?

  (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
end
