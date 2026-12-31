fn check(c: usize, decimal: i128, expected: &str) {
    let got = decimal_to_binary(decimal);
    assert_eq!(got, expected, "case {c}:");
}
