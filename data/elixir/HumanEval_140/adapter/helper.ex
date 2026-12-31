defp check(c, text, expected) do
  got = Solution.fix_spaces(text)

  assert got === expected,
         "case #{c}: got #{inspect(got, printable_limit: :infinity)}, expected #{inspect(expected, printable_limit: :infinity)}"
end
