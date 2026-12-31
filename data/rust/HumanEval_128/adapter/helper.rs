fn check(c: usize, arr: &[i64], expected: Option<i64>) {
    let got = prod_signs(arr);
    assert_eq!(got, expected, "case {c}:");
}
