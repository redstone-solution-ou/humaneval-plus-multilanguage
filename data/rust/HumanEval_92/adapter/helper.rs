fn check(c: usize, x: Number, y: Number, z: Number, expected: bool) {
    let got = any_int(x, y, z);
    assert_eq!(got, expected, "case {c}:");
}
