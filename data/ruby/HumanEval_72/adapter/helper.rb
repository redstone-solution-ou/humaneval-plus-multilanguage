def check(c, q, w, expected)
  got = will_it_fly?(q, w)
  assert_equal(expected, got, "case #{c}:")
end
