defp check(c, list, expected) do
  got = Solution.search(list)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists)}, expected #{inspect(expected, charlists: :as_lists)}"
end
