fn check(c: usize, arr: &[i64], expected: &[i64]) {
    let got = pluck(arr);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
