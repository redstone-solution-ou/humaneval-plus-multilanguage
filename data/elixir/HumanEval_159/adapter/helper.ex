  defp check(c, number, need, remaining, expected) do
    got = Solution.eat(number, need, remaining)

    assert got === expected,
           "case #{c}: eat(#{number}, #{need}, #{remaining}) returned #{inspect(got)}, expected #{inspect(expected)}"
  end
