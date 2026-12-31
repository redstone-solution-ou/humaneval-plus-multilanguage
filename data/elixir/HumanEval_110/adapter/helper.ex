defp check(c, list1, list2, expected) do
  got = Solution.exchange(list1, list2)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
