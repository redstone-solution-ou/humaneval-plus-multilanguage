defp check(c, numbers, expected) do
  got = Solution.rolling_max(numbers)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
           "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
end
