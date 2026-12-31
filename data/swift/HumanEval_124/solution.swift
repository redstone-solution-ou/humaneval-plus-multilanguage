import Foundation

/// Validates a date string.
///
/// The date is valid if all of the following rules are satisfied:
/// 1. The date string is not empty.
/// 2. The number of days is not less than 1 or higher than 31 for months
///    1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
///    than 30 for months 4, 6, 9, 11. The number of days is not less than 1
///    or higher than 29 for month 2.
/// 3. The month is not less than 1 or higher than 12.
/// 4. The date is in the format `mm-dd-yyyy`.
///
/// Examples:
/// ```swift
/// isValidDate("03-11-2000") // true
/// isValidDate("15-01-2012") // false
/// isValidDate("04-0-2040")  // false
/// isValidDate("06-04-2020") // true
/// isValidDate("06/04/2020") // false
/// ```
///
/// - Parameter date: The date string to validate.
/// - Returns: `true` if the date is valid, otherwise `false`.
func isValidDate(_ date: String) -> Bool {
    let bytes = Array(date.utf8)
    guard bytes.count == 10 else { return false }

    let dash = UInt8(ascii: "-")
    let zero = UInt8(ascii: "0")
    let nine = UInt8(ascii: "9")
    for (index, byte) in bytes.enumerated() {
        if index == 2 || index == 5 {
            guard byte == dash else { return false }
        } else {
            guard byte >= zero && byte <= nine else { return false }
        }
    }

    let month = Int(bytes[0] - zero) * 10 + Int(bytes[1] - zero)
    let day = Int(bytes[3] - zero) * 10 + Int(bytes[4] - zero)

    let maxDay: Int
    switch month {
    case 1, 3, 5, 7, 8, 10, 12:
        maxDay = 31
    case 4, 6, 9, 11:
        maxDay = 30
    case 2:
        maxDay = 29
    default:
        return false
    }
    return day >= 1 && day <= maxDay
}
