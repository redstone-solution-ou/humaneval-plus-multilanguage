  defp check(c, paren_string, expected) do
    got = Solution.parse_nested_parens(paren_string)

    assert got === expected,
           "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
             "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
  end
