import Foundation

/// Returns an array of size `n` such that the value of the element at index `i`
/// is the factorial of `i` if `i` is even, or the sum of the numbers from 1 to `i`
/// otherwise.
///
/// `i` starts from 1.
/// The factorial of `i` is the multiplication of the numbers from 1 to `i`
/// (1 * 2 * ... * i).
///
/// `n` is non-negative, and small enough that each element of the result fits in an `Int`.
///
/// Example:
/// ```swift
/// f(5) == [1, 2, 6, 24, 15]
/// ```
func f(_ n: Int) -> [Int] {
    guard n > 0 else { return [] }
    var result: [Int] = []
    result.reserveCapacity(n)
    var factorial = 1
    for i in 1...n {
        if i % 2 == 0 {
            // Update the factorial only at even indices, so that an odd last
            // index never overflows on a factorial that is not in the result.
            factorial *= (i - 1) * i
            result.append(factorial)
        } else {
            result.append(i * (i + 1) / 2)
        }
    }
    return result
}
