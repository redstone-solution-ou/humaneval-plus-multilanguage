fn check(c: usize, numbers: &[i64], expected: bool) {
    let got = triples_sum_to_zero(numbers);
    assert_eq!(got, expected, "case {c}:");
}
