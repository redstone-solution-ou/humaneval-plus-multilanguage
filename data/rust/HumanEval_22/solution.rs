/// A dynamically typed value.
#[derive(Debug, Clone, PartialEq)]
pub enum Value {
    Null,
    Bool(bool),
    Int(i64),
    Float(f64),
    Str(String),
    List(Vec<Value>),
    /// The key-value pairs of a dictionary.
    Dict(Vec<(Value, Value)>),
}

/// Filters the given slice of values, keeping only the integers, in their original order.
///
/// Only the top-level `Value::Int` items count: booleans are not integers, and
/// integers nested inside lists or dictionaries are ignored.
///
/// # Examples
///
/// ```
/// let values = [Value::Str("a".to_string()), Value::Float(3.14), Value::Int(5)];
/// assert_eq!(filter_integers(&values), vec![5]);
///
/// let values = [
///     Value::Int(1),
///     Value::Int(2),
///     Value::Int(3),
///     Value::Str("abc".to_string()),
///     Value::Dict(vec![]),
///     Value::List(vec![]),
/// ];
/// assert_eq!(filter_integers(&values), vec![1, 2, 3]);
/// ```
pub fn filter_integers(values: &[Value]) -> Vec<i64> {
    values
        .iter()
        .filter_map(|value| match value {
            Value::Int(n) => Some(*n),
            _ => None,
        })
        .collect()
}
