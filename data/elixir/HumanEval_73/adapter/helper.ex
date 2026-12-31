defp check(c, arr, expected) do
  got = Solution.smallest_change(arr)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
