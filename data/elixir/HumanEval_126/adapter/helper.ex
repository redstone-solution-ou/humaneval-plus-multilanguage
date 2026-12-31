  defp check(c, list, expected) do
    got = Solution.is_sorted(list)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
