def check(c, music_string, expected)
  got = parse_music(music_string)
  assert_equal(expected, got, "case #{c}:")
end
