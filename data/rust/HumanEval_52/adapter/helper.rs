fn check(c: usize, numbers: &[f64], threshold: f64, expected: bool) {
    let got = below_threshold(numbers, threshold);
    assert_eq!(got, expected, "case {c}:");
}
