defp check(c, s, expected) do
  got = Solution.digit_sum(s)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
