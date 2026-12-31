defp check(c, lst1, lst2, expected) do
  got = Solution.total_match(lst1, lst2)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
