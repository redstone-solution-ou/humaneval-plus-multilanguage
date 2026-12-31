defp check(c, x, base, expected) do
  got = Solution.change_base(x, base)

  assert got === expected,
         "case #{c}: change_base(#{inspect(x)}, #{inspect(base)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
