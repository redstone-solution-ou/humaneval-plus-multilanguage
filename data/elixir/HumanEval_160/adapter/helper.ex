defp check(c, operators, operands, expected) do
  got = Solution.do_algebra(operators, operands)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
