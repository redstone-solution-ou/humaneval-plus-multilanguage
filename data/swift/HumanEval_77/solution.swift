import Foundation

/// Returns `true` if the integer `a` is the cube of some integer, and `false` otherwise.
///
/// The cube root may be negative or zero.
///
/// - Note: You may assume the input is always valid.
///
/// Examples:
/// ```swift
/// isCube(1)    // true
/// isCube(2)    // false
/// isCube(-1)   // true
/// isCube(64)   // true
/// isCube(0)    // true
/// isCube(180)  // false
/// ```
func isCube(_ a: Int) -> Bool {
    // The sign does not matter: (-r)^3 == -(r^3).
    // The magnitude is at most 2^63, so the root is at most 2^21 and its cube fits in UInt.
    let magnitude = a.magnitude
    let root = UInt(cbrt(Double(magnitude)).rounded())
    return root * root * root == magnitude
}
