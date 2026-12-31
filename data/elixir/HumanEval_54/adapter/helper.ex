defp check(c, s0, s1, expected) do
  got = Solution.same_chars?(s0, s1)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
