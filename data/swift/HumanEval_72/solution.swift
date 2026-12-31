import Foundation

/// Returns `true` if the object `q` will fly, and `false` otherwise.
///
/// The object `q` will fly if it is balanced (its elements form a palindrome)
/// and the sum of its elements is less than or equal to the maximum possible
/// weight `w`.
///
/// Examples:
///
///     willItFly([1, 2], 5) // false
///     // 1+2 is less than the maximum possible weight, but it's unbalanced.
///
///     willItFly([3, 2, 3], 1) // false
///     // It's balanced, but 3+2+3 is more than the maximum possible weight.
///
///     willItFly([3, 2, 3], 9) // true
///     // 3+2+3 is less than the maximum possible weight, and it's balanced.
///
///     willItFly([3], 5) // true
///     // 3 is less than the maximum possible weight, and it's balanced.
func willItFly(_ q: [Double], _ w: Double) -> Bool {
    return q.reduce(0, +) <= w && q.elementsEqual(q.reversed())
}
