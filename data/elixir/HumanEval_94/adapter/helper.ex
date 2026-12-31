defp check(c, lst, expected) do
  got = Solution.skjkasdkd(lst)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
