  defp check(c, list, expected) do
    got = Solution.monotonic?(list)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
