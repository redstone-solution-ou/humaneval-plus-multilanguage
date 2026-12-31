fn check(c: usize, lst1: &[&str], lst2: &[&str], expected: &[&str]) {
    let got = total_match(lst1, lst2);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
