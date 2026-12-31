/// A real number, given as an integer, a float, or a string.
#[derive(Debug, Clone, PartialEq)]
pub enum Value {
    Int(i64),
    Float(f64),
    /// The text of a real number. The decimal separator is `.` or `,`.
    Str(String),
}

/// Returns the larger of two values, unchanged and in its original variant.
///
/// Each value is an integer, a float, or a string that represents a real number.
/// The values are compared by their numeric value, as `f64`.
/// Returns `None` if the values are equal.
///
/// Note: if a real number is represented as a string, the decimal separator
/// might be `.` or `,`.
///
/// # Examples
///
/// ```
/// assert_eq!(compare_one(Value::Int(1), Value::Float(2.5)), Some(Value::Float(2.5)));
/// assert_eq!(
///     compare_one(Value::Int(1), Value::Str("2,3".to_string())),
///     Some(Value::Str("2,3".to_string()))
/// );
/// assert_eq!(
///     compare_one(Value::Str("5,1".to_string()), Value::Str("6".to_string())),
///     Some(Value::Str("6".to_string()))
/// );
/// assert_eq!(compare_one(Value::Str("1".to_string()), Value::Int(1)), None);
/// ```
pub fn compare_one(a: Value, b: Value) -> Option<Value> {
    let x = to_f64(&a);
    let y = to_f64(&b);
    if x == y {
        None
    } else if x > y {
        Some(a)
    } else {
        Some(b)
    }
}

fn to_f64(value: &Value) -> f64 {
    match value {
        Value::Int(n) => *n as f64,
        Value::Float(x) => *x,
        Value::Str(s) => s
            .trim()
            .replace(',', ".")
            .parse()
            .expect("the string must represent a real number"),
    }
}
