fn check(c: usize, n: i64, expected: bool) {
    let got = is_equal_to_sum_even(n);
    assert_eq!(got, expected, "case {c}:");
}
