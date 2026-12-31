import Foundation

private enum LetterCase {
    case lower
    case upper
}

/// Returns the case shared by all cased letters of `text`, or `nil` if the
/// letters have different cases or if there is no cased letter.
private func letterCase(of text: String) -> LetterCase? {
    var result: LetterCase?
    for scalar in text.unicodeScalars {
        let current: LetterCase
        if scalar.properties.generalCategory == .titlecaseLetter {
            return nil
        } else if scalar.properties.isLowercase {
            current = .lower
        } else if scalar.properties.isUppercase {
            current = .upper
        } else {
            continue
        }
        if let previous = result, previous != current {
            return nil
        }
        result = current
    }
    return result
}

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
    var common: LetterCase?
    for key in dict.keys {
        guard let text = key.base as? String,
              let current = letterCase(of: text) else {
            return false
        }
        if let previous = common, previous != current {
            return false
        }
        common = current
    }
    return common != nil
}
