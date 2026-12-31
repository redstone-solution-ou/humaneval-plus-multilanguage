def check(c, lst, expected)
  got = solution(lst)
  assert_equal(expected, got, "case #{c}:")
end
