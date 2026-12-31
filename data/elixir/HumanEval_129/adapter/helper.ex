defp check(c, grid, k, expected) do
  got = Solution.min_path(grid, k)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
           "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
end
