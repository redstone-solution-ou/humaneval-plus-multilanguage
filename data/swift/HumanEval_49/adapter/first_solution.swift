/// Returns `a * b` modulo `m` without overflow, for `a` and `b` in `0..<m`.
private func multiplyModulo(_ a: Int, _ b: Int, _ m: Int) -> Int {
    m.dividingFullWidth(a.multipliedFullWidth(by: b)).remainder
}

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
    var result = 1 % p
    var base = 2 % p
    var exponent = n
    while exponent > 0 {
        if exponent & 1 == 1 {
            result = multiplyModulo(result, base, p)
        }
        base = multiplyModulo(base, base, p)
        exponent >>= 1
    }
    return result
}
