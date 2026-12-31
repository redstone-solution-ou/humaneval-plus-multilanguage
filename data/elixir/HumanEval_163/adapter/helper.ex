defp check(c, a, b, expected) do
  got = Solution.generate_integers(a, b)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists)}, expected #{inspect(expected, charlists: :as_lists)}"
end
