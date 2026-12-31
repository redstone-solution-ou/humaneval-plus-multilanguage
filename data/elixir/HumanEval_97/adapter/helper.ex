defp check(c, a, b, expected) do
  got = Solution.multiply(a, b)

  assert got === expected,
         "case #{c}: multiply(#{inspect(a)}, #{inspect(b)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
