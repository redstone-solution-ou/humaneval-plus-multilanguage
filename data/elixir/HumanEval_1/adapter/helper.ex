defp check(c, paren_string, expected) do
  got = Solution.separate_paren_groups(paren_string)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity, printable_limit: :infinity)}, " <>
           "expected #{inspect(expected, limit: :infinity, printable_limit: :infinity)}"
end
