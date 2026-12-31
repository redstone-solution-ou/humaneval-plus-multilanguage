  defp check(c, strings, expected) do
    got = Solution.match_parens(strings)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
