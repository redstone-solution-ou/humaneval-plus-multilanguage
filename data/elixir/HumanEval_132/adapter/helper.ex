  defp check(c, string, expected) do
    got = Solution.nested?(string)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
