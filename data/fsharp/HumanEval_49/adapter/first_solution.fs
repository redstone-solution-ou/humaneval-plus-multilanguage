module Solution

/// Returns 2 to the power n, modulo p (be aware of numerics).
///
/// Examples:
///   modp 3L 5L = 3L
///   modp 1101L 101L = 2L
///   modp 0L 101L = 1L
///   modp 3L 11L = 8L
///   modp 100L 101L = 1L
let modp (n: int64) (p: int64) : int64 =
    // The modular exponentiation uses big integers, so no product can overflow.
    int64 (System.Numerics.BigInteger.ModPow(2I, bigint n, bigint p))
