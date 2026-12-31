  defp check(c, x, y, z, expected) do
    got = Solution.any_int(x, y, z)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
