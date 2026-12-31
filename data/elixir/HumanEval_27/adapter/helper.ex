defp check(c, string, expected) do
  got = Solution.flip_case(string)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
