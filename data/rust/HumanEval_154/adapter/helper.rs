fn check(c: usize, a: &str, b: &str, expected: bool) {
    let got = cycpattern_check(a, b);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
