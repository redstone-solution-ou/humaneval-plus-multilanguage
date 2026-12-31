defp check(c, num, expected) do
  got = Solution.even_odd_count(num)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
