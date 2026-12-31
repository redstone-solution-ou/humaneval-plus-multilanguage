defp check(c, numbers, delimiter, expected) do
  got = Solution.intersperse(numbers, delimiter)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
           "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
end
