use std::collections::HashMap;

/// Returns `true` if all keys of the map are in lower case or all keys are in
/// upper case, and `false` otherwise.
///
/// A key is in lower case if it contains at least one lowercase letter and no
/// uppercase letters, and in upper case if it contains at least one uppercase
/// letter and no lowercase letters. Characters that are not letters, such as
/// digits and underscores, do not affect the case of a key, so a key without
/// any letters is in neither case.
///
/// Returns `false` if the map is empty.
///
/// # Examples
///
/// ```
/// let dict = HashMap::from([
///     ("a".to_string(), "apple"),
///     ("b".to_string(), "banana"),
/// ]);
/// assert_eq!(check_dict_case(&dict), true);
///
/// let dict = HashMap::from([
///     ("a".to_string(), "apple"),
///     ("A".to_string(), "banana"),
///     ("B".to_string(), "banana"),
/// ]);
/// assert_eq!(check_dict_case(&dict), false);
///
/// let dict = HashMap::from([
///     ("a".to_string(), "apple"),
///     ("8".to_string(), "banana"),
/// ]);
/// assert_eq!(check_dict_case(&dict), false);
///
/// let dict = HashMap::from([
///     ("Name".to_string(), "John"),
///     ("Age".to_string(), "36"),
///     ("City".to_string(), "Houston"),
/// ]);
/// assert_eq!(check_dict_case(&dict), false);
///
/// let dict = HashMap::from([
///     ("STATE".to_string(), "NC"),
///     ("ZIP".to_string(), "12345"),
/// ]);
/// assert_eq!(check_dict_case(&dict), true);
/// ```
pub fn check_dict_case<V>(dict: &HashMap<String, V>) -> bool {
    !dict.is_empty()
        && (dict.keys().all(|key| is_lower(key)) || dict.keys().all(|key| is_upper(key)))
}

fn is_lower(s: &str) -> bool {
    s.chars().any(char::is_lowercase) && !s.chars().any(char::is_uppercase)
}

fn is_upper(s: &str) -> bool {
    s.chars().any(char::is_uppercase) && !s.chars().any(char::is_lowercase)
}
