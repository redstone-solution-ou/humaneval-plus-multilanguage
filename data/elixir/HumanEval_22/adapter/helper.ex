  defp check(c, values, expected) do
    got = Solution.filter_integers(values)

    assert got === expected,
           "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
             "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
  end
