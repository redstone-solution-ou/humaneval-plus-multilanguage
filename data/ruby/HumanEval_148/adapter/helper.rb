def check(c, planet1, planet2, expected)
  got = planets_between(planet1, planet2)
  assert_equal(expected, got, "case #{c}:")
end
