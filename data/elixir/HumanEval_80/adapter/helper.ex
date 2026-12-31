defp check(c, s, expected) do
  got = Solution.happy?(s)

  assert got === expected,
         "case #{c}: happy?(#{inspect(s)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
