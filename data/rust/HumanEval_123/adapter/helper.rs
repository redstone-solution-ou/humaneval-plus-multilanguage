fn check(c: usize, n: i128, expected: &[i128]) {
    let got = get_odd_collatz(n);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
