fn check(c: usize, numbers: &[i64], expected: &[i64]) {
    let got = remove_duplicates(numbers);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
