module Solution

/// Everyone knows the Fibonacci sequence: it was studied deeply by mathematicians
/// in the last couple of centuries. However, what people don't know is the
/// Tribonacci sequence.
///
/// The Tribonacci sequence t is defined by the recurrence:
///
///     t(1) = 3
///     t(n) = 1 + n / 2, if n is even
///     t(n) = t(n - 1) + t(n - 2) + t(n + 1), if n is odd
///
/// For example:
///
///     t(2) = 1 + (2 / 2) = 2
///     t(4) = 3
///     t(3) = t(2) + t(1) + t(4)
///          = 2 + 3 + 3 = 8
///
/// Given a non-negative integer n, return a list of the first n + 1 numbers of
/// the Tribonacci sequence, from t(0) to t(n), as floats.
///
/// Examples:
///
///     tri 3L = [1.0; 3.0; 2.0; 8.0]
let tri (n: int64) : float list =
    failwith "not implemented"
