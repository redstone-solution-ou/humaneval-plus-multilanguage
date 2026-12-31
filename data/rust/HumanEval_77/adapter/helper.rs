fn check(c: usize, a: i128, expected: bool) {
    let got = is_cube(a);
    assert_eq!(got, expected, "case {c}: is_cube({a}) returned {got}, expected {expected}");
}
