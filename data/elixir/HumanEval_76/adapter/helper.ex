  defp check(c, x, n, expected) do
    got = Solution.simple_power?(x, n)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
