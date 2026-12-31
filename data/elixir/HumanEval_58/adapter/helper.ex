defp check(c, list1, list2, expected) do
  got = Solution.common(list1, list2)

  assert got === expected,
         "case #{c}: got #{show(got)}, expected #{show(expected)}"
end

defp show(value), do: inspect(value, charlists: :as_lists, limit: :infinity)
