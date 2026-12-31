defp check(c, n, expected) do
  got = Solution.largest_divisor(n)

  assert got === expected,
         "case #{c}: largest_divisor(#{inspect(n)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
