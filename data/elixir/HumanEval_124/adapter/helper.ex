defp check(c, date, expected) do
  got = Solution.valid_date?(date)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
