defp check(c, brackets, expected) do
  got = Solution.correct_bracketing(brackets)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
