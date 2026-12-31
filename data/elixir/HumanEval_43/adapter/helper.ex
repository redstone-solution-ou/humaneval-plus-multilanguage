  defp check(c, list, expected) do
    got = Solution.pairs_sum_to_zero?(list)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
