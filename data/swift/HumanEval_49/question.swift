/// Returns 2^n modulo `p` (be aware of numerics: 2^n itself may not fit in an `Int`).
///
/// - Parameters:
///   - n: The exponent, a non-negative integer.
///   - p: The modulus, a positive integer.
/// - Returns: The remainder of the division of 2^n by `p`.
///
/// Examples:
/// ```swift
/// modp(3, 5)      // 3
/// modp(1101, 101) // 2
/// modp(0, 101)    // 1
/// modp(3, 11)     // 8
/// modp(100, 101)  // 1
/// ```
func modp(_ n: Int, _ p: Int) -> Int {
    fatalError("not implemented")
}
