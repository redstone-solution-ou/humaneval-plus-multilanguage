fn check(c: usize, lst: &[f64], expected: i64) {
    let got = sum_squares(lst);
    assert_eq!(got, expected, "case {c}:");
}
