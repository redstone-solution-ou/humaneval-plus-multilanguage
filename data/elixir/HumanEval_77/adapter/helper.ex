  defp check(c, a, expected) do
    got = Solution.cube?(a)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
