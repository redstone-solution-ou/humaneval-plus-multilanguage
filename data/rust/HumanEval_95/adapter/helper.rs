use std::collections::HashMap;

#[allow(dead_code)]
#[derive(Debug, Clone, PartialEq)]
enum Value {
    Int(i64),
    Float(f64),
    Str(String),
}

fn check(c: usize, dict: HashMap<String, Value>, expected: bool) {
    let got = check_dict_case(&dict);
    assert_eq!(got, expected, "case {c}:");
}
