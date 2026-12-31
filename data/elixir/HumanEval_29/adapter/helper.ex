  defp check(c, strings, prefix, expected) do
    got = Solution.filter_by_prefix(strings, prefix)

    assert got === expected,
           "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
  end
