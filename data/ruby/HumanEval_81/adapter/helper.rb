def check(c, grades, expected)
  got = numerical_letter_grade(grades)
  assert_equal(expected, got, "case #{c}:")
end
