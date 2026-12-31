  defp check(c, list, expected) do
    got = Solution.largest_smallest_integers(list)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
