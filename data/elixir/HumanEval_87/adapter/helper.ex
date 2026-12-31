defp check(c, lst, x, expected) do
  got = Solution.get_row(lst, x)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
end
