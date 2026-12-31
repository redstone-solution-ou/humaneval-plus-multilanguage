fn check(c: usize, strings: &[&str], expected: Option<&str>) {
    let got = longest(strings);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
