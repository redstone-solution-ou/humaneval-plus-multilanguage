defp check(c, n, expected) do
  got = Solution.factorize(n)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
           "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
end
