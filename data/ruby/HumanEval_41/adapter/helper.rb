  def check(c, n, expected)
    got = car_race_collision(n)
    assert_equal(expected, got, "case #{c}:")
  end
