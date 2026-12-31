fn check(c: usize, side_a: f64, side_b: f64, side_c: f64, expected: bool) {
    let got = right_angle_triangle(side_a, side_b, side_c);
    assert_eq!(got, expected, "case {c}:");
}
