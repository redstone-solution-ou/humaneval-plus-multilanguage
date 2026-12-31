  defp check(c, arr, expected) do
    got = Solution.move_one_ball(arr)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
