  defp check(c, arr, expected) do
    got = Solution.sort_array(arr)

    assert got === expected,
           "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
             "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
  end
