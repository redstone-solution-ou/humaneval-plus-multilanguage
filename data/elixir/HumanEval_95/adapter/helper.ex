  defp check(c, map, expected) do
    got = Solution.check_map_case(map)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
