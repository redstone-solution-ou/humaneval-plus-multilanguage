defp check(c, lst, expected) do
  got = Solution.add(lst)

  assert got === expected,
         "case #{c}: add(#{inspect(lst, charlists: :as_lists)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
