def check(c, game, guess, expected)
  got = compare(game, guess)
  assert_equal(expected, got, "case #{c}:")
end
