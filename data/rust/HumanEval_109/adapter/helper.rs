fn check(c: usize, arr: &[i64], expected: bool) {
    let got = move_one_ball(arr);
    assert_eq!(got, expected, "case {c}:");
}
