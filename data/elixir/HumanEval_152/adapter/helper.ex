defp check(c, game, guess, expected) do
  got = Solution.compare(game, guess)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
           "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
end
