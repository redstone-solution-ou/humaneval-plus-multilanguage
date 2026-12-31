defp check(c, n, expected) do
  got = Solution.prime?(n)

  assert got === expected,
         "case #{c}: prime?(#{inspect(n)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
