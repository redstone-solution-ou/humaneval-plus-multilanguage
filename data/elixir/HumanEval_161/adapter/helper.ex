defp check(c, s, expected) do
  got = Solution.solve(s)

  assert got == expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
