fn check(c: usize, grades: &[f64], expected: &[&str]) {
    let got = numerical_letter_grade(grades);
    assert_eq!(got, expected, "case {c}:");
}
