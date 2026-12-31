defp check(c, number, expected) do
  got = Solution.int_to_mini_roman(number)

  assert got === expected,
         "case #{c}: int_to_mini_roman(#{inspect(number)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
