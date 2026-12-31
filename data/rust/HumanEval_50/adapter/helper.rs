fn check(c: usize, s: &str, expected: &str) {
    let got = decode_shift(s);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
