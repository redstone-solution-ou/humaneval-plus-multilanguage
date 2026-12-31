fn check(c: usize, n: i64, expected: i64) {
    let got = get_max_triples(n);
    assert_eq!(got, expected, "case {c}:");
}
