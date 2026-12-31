fn check(c: usize, n: i64, expected: i64) {
    let got = car_race_collision(n);
    assert_eq!(got, expected, "case {c}:");
}
