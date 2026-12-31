fn check(c: usize, n: i64, expected: &[i64]) {
    let got = count_up_to(n);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
