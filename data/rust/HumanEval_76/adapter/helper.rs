fn check(c: usize, x: i128, n: i128, expected: bool) {
    let got = is_simple_power(x, n);
    assert_eq!(got, expected, "case {c}: is_simple_power({x}, {n})");
}
