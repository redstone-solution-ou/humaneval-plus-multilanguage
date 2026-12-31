  defp check(c, arr, k, expected) do
    got = Solution.maximum(arr, k)

    assert got === expected,
           "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
             "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
  end
