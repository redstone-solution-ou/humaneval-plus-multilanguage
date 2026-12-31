  defp check(c, planet1, planet2, expected) do
    got = Solution.bf(planet1, planet2)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
