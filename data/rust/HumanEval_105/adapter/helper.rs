fn check(c: usize, arr: &[i64], expected: &[&str]) {
    let got = by_length(arr);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
