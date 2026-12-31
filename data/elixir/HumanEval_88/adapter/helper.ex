defp check(c, array, expected) do
  got = Solution.sort_array(array)

  assert got === expected,
         "case #{c}: got #{show(got)}, expected #{show(expected)}"
end

defp show(value), do: inspect(value, charlists: :as_lists, limit: :infinity)
