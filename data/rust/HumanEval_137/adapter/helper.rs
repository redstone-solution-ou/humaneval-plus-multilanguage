fn same_value(got: &Option<Value>, expected: &Option<Value>) -> bool {
    match (got, expected) {
        (Some(Value::Float(g)), Some(Value::Float(e))) if e.is_finite() => {
            (g - e).abs() <= 1e-06 + 1e-7 * e.abs()
        }
        _ => got == expected,
    }
}

fn check(c: usize, a: Value, b: Value, expected: Option<Value>) {
    let got = compare_one(a, b);
    assert!(
        same_value(&got, &expected),
        "case {c}: got {got:?}, expected {expected:?}"
    );
}
