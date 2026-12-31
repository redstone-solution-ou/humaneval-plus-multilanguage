defp check(c, n, expected) do
  got = Solution.string_sequence(n)

  assert got === expected,
         "case #{c}: string_sequence(#{n}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
