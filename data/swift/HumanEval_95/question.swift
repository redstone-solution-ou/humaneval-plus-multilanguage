import Foundation

/// Returns `true` if all keys of the given dictionary are strings in lower case,
/// or all keys are strings in upper case. Otherwise, returns `false`.
///
/// A string is in lower case (or upper case) if it contains at least one cased
/// letter and all of its cased letters are lowercase (or uppercase). Other
/// characters, such as digits and underscores, are ignored.
///
/// The function returns `false` if the given dictionary is empty.
///
/// Examples:
/// ```swift
/// checkDictCase(["a": "apple", "b": "banana"]) // true
/// checkDictCase(["a": "apple", "A": "banana", "B": "banana"]) // false
/// checkDictCase(["a": "apple", 8: "banana"]) // false
/// checkDictCase(["Name": "John", "Age": "36", "City": "Houston"]) // false
/// checkDictCase(["STATE": "NC", "ZIP": "12345"]) // true
/// ```
func checkDictCase(_ dict: [AnyHashable: Any]) -> Bool {
    fatalError("not implemented")
}
