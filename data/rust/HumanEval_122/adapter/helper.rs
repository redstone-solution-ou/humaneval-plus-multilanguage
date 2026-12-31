fn check(c: usize, arr: &[i64], k: i64, expected: i64) {
    let k = usize::try_from(k).expect("k must be non-negative");
    let got = add_elements(arr, k);
    assert_eq!(got, expected, "case {c}:");
}
