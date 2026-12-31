defp check(c, strings, expected) do
  got = Solution.odd_count(strings)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity, printable_limit: :infinity)}, " <>
           "expected #{inspect(expected, limit: :infinity, printable_limit: :infinity)}"
end
