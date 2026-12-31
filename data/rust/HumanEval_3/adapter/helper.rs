fn check(c: usize, operations: &[i64], expected: bool) {
    let got = below_zero(operations);
    assert_eq!(got, expected, "case {c}:");
}
