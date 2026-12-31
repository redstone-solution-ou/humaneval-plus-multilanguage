fn check(c: usize, lst: &[i64], expected: i128) {
    let got = sum_squares(lst);
    assert_eq!(got, expected, "case {c}:");
}
