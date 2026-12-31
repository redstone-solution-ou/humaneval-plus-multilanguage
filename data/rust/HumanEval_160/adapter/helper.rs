fn check(c: usize, operator: &[&str], operand: &[i64], expected: i64) {
    let got = do_algebra(operator, operand);
    assert_eq!(got, expected, "case {c}:");
}
