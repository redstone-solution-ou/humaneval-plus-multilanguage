  defp check(c, n, expected) do
    got = Solution.count_up_to(n)

    assert got === expected,
           "case #{c}: count_up_to(#{n}) returned #{show(got)}, expected #{show(expected)}"
  end

  defp show(value), do: inspect(value, charlists: :as_lists, limit: :infinity)
