fn check(c: usize, arr: &[f64], expected: i64) {
    let got = can_arrange(arr);
    assert_eq!(got, expected, "case {c}:");
}
