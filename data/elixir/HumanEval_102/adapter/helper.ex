defp check(c, x, y, expected) do
  got = Solution.choose_num(x, y)

  assert got === expected,
         "case #{c}: choose_num(#{inspect(x)}, #{inspect(y)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
