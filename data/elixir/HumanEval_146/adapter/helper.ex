defp check(c, nums, expected) do
  got = Solution.special_filter(nums)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
