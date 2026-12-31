fn check(c: usize, numbers: &str, expected: &str) {
    let got = sort_numbers(numbers);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
