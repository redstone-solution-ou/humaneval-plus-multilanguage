defp check(c, lst, expected) do
  got = Solution.solution(lst)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
