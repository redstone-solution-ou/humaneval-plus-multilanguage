  defp check(c, n, m, expected) do
    got = Solution.rounded_avg(n, m)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
