fn check(c: usize, n: i64, expected: (i64, i64)) {
    let got = even_odd_palindrome(n);
    assert_eq!(got, expected, "case {c}:");
}
