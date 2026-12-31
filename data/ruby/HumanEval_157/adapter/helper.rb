  def check(c, side_a, side_b, side_c, expected)
    got = right_angle_triangle?(side_a, side_b, side_c)
    assert_equal(expected, got, "case #{c}:")
  end
