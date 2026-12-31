  defp check(c, side_a, side_b, side_c, expected) do
    got = Solution.right_angle_triangle?(side_a, side_b, side_c)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
