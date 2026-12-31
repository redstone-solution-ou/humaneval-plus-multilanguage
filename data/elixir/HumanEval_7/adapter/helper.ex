  defp check(c, strings, substring, expected) do
    got = Solution.filter_by_substring(strings, substring)

    assert got === expected,
           "case #{c}: got #{inspect(got, limit: :infinity, printable_limit: :infinity)}, expected #{inspect(expected, limit: :infinity, printable_limit: :infinity)}"
  end
