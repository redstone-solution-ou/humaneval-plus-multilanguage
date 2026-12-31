defp check(c, string, expected) do
  got = Solution.prime_length?(string)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
