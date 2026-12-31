  defp check(c, n, p, expected) do
    got = Solution.modp(n, p)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
