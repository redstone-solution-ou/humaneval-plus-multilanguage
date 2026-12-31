  defp check(c, lst, expected) do
    got = Solution.sorted_list_sum(lst)

    assert got === expected,
           "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
  end
