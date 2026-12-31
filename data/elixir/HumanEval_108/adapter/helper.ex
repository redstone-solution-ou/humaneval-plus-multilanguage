  defp check(c, arr, expected) do
    got = Solution.count_nums(arr)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
