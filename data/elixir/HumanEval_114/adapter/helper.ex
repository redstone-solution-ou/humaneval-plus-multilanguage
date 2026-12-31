defp check(c, nums, expected) do
  got = Solution.min_sub_array_sum(nums)

  assert got === expected,
         "case #{c}: got #{inspect(got, charlists: :as_lists)}, expected #{inspect(expected, charlists: :as_lists)}"
end
