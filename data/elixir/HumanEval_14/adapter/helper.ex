defp check(c, string, expected) do
  got = Solution.all_prefixes(string)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity, printable_limit: :infinity)}, " <>
           "expected #{inspect(expected, limit: :infinity, printable_limit: :infinity)}"
end
