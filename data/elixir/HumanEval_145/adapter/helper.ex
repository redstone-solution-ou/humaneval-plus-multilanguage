  defp check(c, nums, expected) do
    got = Solution.order_by_points(nums)

    assert got === expected,
           "case #{c}: got #{show(got)}, expected #{show(expected)}"
  end

  defp show(value), do: inspect(value, charlists: :as_lists, limit: :infinity)
