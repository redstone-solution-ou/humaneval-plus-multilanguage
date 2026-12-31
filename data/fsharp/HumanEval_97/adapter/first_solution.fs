module Solution

/// Returns the product of the unit digits of two integers.
/// The sign of each integer is ignored: the unit digit of -15L is 5L.
/// Assume the input is always valid.
///
/// Examples:
///   multiply 148L 412L = 16L
///   multiply 19L 28L = 72L
///   multiply 2020L 1851L = 0L
///   multiply 14L (-15L) = 20L
let multiply (a: int64) (b: int64) : int64 =
    let unitDigit (n: int64) = abs (n % 10L)
    unitDigit a * unitDigit b
