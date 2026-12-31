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
    fatalError("not implemented")
}
