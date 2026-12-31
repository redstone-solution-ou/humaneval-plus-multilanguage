  defp check(c, arr, expected) do
    got = Solution.can_arrange(arr)

    assert got === expected,
           "case #{c}: got #{inspect(got, charlists: :as_lists)}, expected #{inspect(expected, charlists: :as_lists)}"
  end
