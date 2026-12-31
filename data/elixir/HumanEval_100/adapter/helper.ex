defp check(c, n, expected) do
  got = Solution.make_a_pile(n)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity, charlists: :as_lists)}, " <>
           "expected #{inspect(expected, limit: :infinity, charlists: :as_lists)}"
end
