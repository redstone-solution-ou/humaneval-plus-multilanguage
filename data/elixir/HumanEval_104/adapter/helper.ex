defp check(c, x, expected) do
  got = Solution.unique_digits(x)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity, charlists: :as_lists)}, " <>
           "expected #{inspect(expected, limit: :infinity, charlists: :as_lists)}"
end
