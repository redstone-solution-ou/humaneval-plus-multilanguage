fn check(c: usize, l: &[i64], expected: bool) {
    let got = pairs_sum_to_zero(l);
    assert_eq!(got, expected, "case {c}:");
}
