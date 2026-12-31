defp check(c, n, expected) do
  got = Solution.car_race_collision(n)

  assert got === expected,
         "case #{c}: car_race_collision(#{inspect(n)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
