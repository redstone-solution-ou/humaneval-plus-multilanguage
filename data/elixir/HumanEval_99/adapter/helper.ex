defp check(c, value, expected) do
  got = Solution.closest_integer(value)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
