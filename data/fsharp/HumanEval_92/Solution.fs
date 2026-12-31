module Solution

/// A number that is either a 64-bit integer or a floating-point value.
type Number =
    | Int of int64
    | Float of float

/// Takes 3 numbers.
/// Returns true if one of the numbers is equal to the sum of the other two, and all numbers are integers.
/// Returns false in any other case.
///
/// Only an Int counts as an integer: a Float never does, even when it has no fractional part (such as Float 3.0).
/// The sums are the exact mathematical sums: they do not wrap around on 64-bit overflow.
///
/// Examples:
///     anyInt (Int 5L) (Int 2L) (Int 7L) = true
///     anyInt (Int 3L) (Int 2L) (Int 2L) = false
///     anyInt (Int 3L) (Int -2L) (Int 1L) = true
///     anyInt (Float 3.6) (Float -2.2) (Int 2L) = false
let anyInt (x: Number) (y: Number) (z: Number) : bool =
    match x, y, z with
    | Int a, Int b, Int c ->
        // Use bigint so that the sums cannot overflow.
        let a, b, c = bigint a, bigint b, bigint c
        a + b = c || a + c = b || b + c = a
    | _ -> false
