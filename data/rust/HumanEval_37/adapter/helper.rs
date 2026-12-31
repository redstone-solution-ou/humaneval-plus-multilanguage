fn check(c: usize, l: &[i64], expected: &[i64]) {
    let got: Vec<i64> = sort_even(l);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
