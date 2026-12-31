defp check(c, list, expected) do
  got = Solution.next_smallest(list)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
