fn check(c: usize, planet1: &str, planet2: &str, expected: &[&str]) {
    let got = bf(planet1, planet2);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
