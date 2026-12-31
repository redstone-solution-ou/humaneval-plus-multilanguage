fn check(c: usize, numbers: &[i64], delimiter: i64, expected: &[i64]) {
    let got = intersperse(numbers, delimiter);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
