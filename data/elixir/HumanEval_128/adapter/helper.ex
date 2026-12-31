defp check(c, arr, expected) do
  got = Solution.prod_signs(arr)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
