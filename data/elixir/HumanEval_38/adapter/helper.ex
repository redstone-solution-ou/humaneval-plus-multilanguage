defp check(c, s, expected) do
  got = Solution.decode_cyclic(s)

  assert got === expected,
         "case #{c}: got #{inspect(got, printable_limit: :infinity)}, expected #{inspect(expected, printable_limit: :infinity)}"
end
