fn check(c: usize, array: &[i64], expected: &[i64]) {
    let got = sort_array(array);
    assert_eq!(got, expected, "case {c}:");
}
