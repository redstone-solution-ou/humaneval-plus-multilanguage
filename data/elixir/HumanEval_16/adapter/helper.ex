defp check(c, string, expected) do
  got = Solution.count_distinct_characters(string)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
