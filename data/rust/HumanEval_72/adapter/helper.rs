fn check(c: usize, q: &[i64], w: i64, expected: bool) {
    let got = will_it_fly(q, w);
    assert_eq!(got, expected, "case {c}:");
}
