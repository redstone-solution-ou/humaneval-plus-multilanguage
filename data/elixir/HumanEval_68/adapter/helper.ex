defp check(c, arr, expected) do
  got = Solution.pluck(arr)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists)}, " <>
           "expected #{inspect(expected, charlists: :as_lists)}"
end
