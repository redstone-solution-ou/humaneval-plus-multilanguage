defp check(c, list, expected) do
  got = Solution.strange_sort_list(list)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity, charlists: :as_lists)}, " <>
           "expected #{inspect(expected, limit: :infinity, charlists: :as_lists)}"
end
