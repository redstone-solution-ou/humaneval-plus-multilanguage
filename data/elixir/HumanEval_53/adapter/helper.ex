  defp check(c, x, y, expected) do
    got = Solution.add(x, y)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
