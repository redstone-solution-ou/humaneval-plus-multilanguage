fn check(c: usize, strings: &[&str], expected: &str) {
    let got = concatenate(strings);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
