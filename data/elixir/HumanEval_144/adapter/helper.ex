  defp check(c, x, n, expected) do
    got = Solution.simplify(x, n)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
