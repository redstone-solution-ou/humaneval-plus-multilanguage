import Foundation

/// Returns the number of elements of `nums` that are greater than 10 and
/// whose first and last digits are both odd (1, 3, 5, 7, 9).
///
/// For example:
///
///     specialFilter([15, -73, 14, -15]) // 1
///     specialFilter([33, -2, -3, 45, 21, 109]) // 2
///
/// - Parameter nums: The integers to examine.
/// - Returns: The number of elements that satisfy both conditions.
func specialFilter(_ nums: [Int]) -> Int {
    var count = 0
    for num in nums where num > 10 && num % 2 == 1 {
        if firstDigit(of: num) % 2 == 1 {
            count += 1
        }
    }
    return count
}

/// Returns the most significant decimal digit of a positive integer.
private func firstDigit(of number: Int) -> Int {
    var remaining = number
    while remaining >= 10 {
        remaining /= 10
    }
    return remaining
}
