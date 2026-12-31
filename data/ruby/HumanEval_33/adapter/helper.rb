  def same?(expected, got)
    case expected
    when Array
      got.is_a?(Array) && got.length == expected.length &&
        expected.zip(got).all? { |e, g| same?(e, g) }
    when Float
      return false unless got.is_a?(Integer) || got.is_a?(Float)

      got == expected || (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
    else
      expected == got
    end
  end

  def check(c, list, expected)
    got = sort_third(list)
    assert(same?(expected, got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end
