import Foundation

/// Returns whether `x` is a simple power of `n`.
///
/// `x` is a simple power of `n` if raising `n` to some integer exponent
/// gives exactly `x`.
///
/// For example:
///
///     isSimplePower(1, of: 4) // true
///     isSimplePower(2, of: 2) // true
///     isSimplePower(8, of: 2) // true
///     isSimplePower(3, of: 2) // false
///     isSimplePower(3, of: 1) // false
///     isSimplePower(5, of: 3) // false
func isSimplePower(_ x: Int, of n: Int) -> Bool {
    // n to the power 0 is 1 for every n.
    if x == 1 { return true }
    if n == 0 { return x == 0 }
    if x == 0 || n == 1 { return false }
    if n == -1 { return x == -1 }

    // Here |n| >= 2 and x != 0, so dividing ends and cannot overflow.
    var remaining = x
    while remaining % n == 0 {
        remaining /= n
    }
    return remaining == 1
}
