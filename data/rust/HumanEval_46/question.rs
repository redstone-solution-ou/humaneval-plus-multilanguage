/// Computes the `n`-th element of the Fib4 number sequence.
///
/// The Fib4 number sequence is similar to the Fibonacci sequence and is
/// defined as follows:
///
/// - `fib4(0) -> 0`
/// - `fib4(1) -> 0`
/// - `fib4(2) -> 2`
/// - `fib4(3) -> 0`
/// - `fib4(n) -> fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)`
///
/// Write a function that efficiently computes the `n`-th element of the
/// sequence. Do not use recursion.
///
/// `n` is non-negative, and the result always fits in an `i128`.
///
/// # Examples
///
/// ```
/// assert_eq!(fib4(5), 4);
/// assert_eq!(fib4(6), 8);
/// assert_eq!(fib4(7), 14);
/// ```
pub fn fib4(n: i64) -> i128 {
    todo!()
}
