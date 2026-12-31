fn check(c: usize, arr: &[i64], expected: i64) {
    let got = smallest_change(arr);
    assert_eq!(got as i128, expected as i128, "case {c}:");
}
