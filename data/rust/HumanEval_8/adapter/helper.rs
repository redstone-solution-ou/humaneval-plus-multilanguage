fn check(c: usize, numbers: &[i64], expected: (i64, i64)) {
    let got = sum_product(numbers);
    assert_eq!(got, expected, "case {c}:");
}
