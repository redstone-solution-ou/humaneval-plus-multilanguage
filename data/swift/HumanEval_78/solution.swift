/// Counts the hexadecimal digits of a hexadecimal number that are primes.
///
/// A prime number, or a prime, is a natural number greater than 1 that is not
/// a product of two smaller natural numbers.
/// Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
/// Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
/// So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
///
/// - Note: You may assume that the input is always a correct hexadecimal number
///   or an empty string, and that the symbols A, B, C, D, E, F are always
///   uppercase.
///
/// Examples:
/// ```swift
/// hexKey("AB")                // 1
/// hexKey("1077E")             // 2
/// hexKey("ABED1A33")          // 4
/// hexKey("123456789ABCDEF0")  // 6
/// hexKey("2020")              // 2
/// ```
///
/// - Parameter num: The hexadecimal number, as a string.
/// - Returns: The number of digits of `num` that are primes.
func hexKey(_ num: String) -> Int {
    var count = 0
    for scalar in num.unicodeScalars {
        switch scalar {
        case "2", "3", "5", "7", "B", "D":
            count += 1
        default:
            break
        }
    }
    return count
}
