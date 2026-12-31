/// The FibFib number sequence is a sequence similar to the Fibonacci sequence
/// that is defined as follows:
///
/// - `fibfib(0) == 0`
/// - `fibfib(1) == 0`
/// - `fibfib(2) == 1`
/// - `fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)`
///
/// Efficiently computes the `n`-th element of the FibFib number sequence.
/// `n` is non-negative, and the result fits in an `i128`.
///
/// # Examples
///
/// ```
/// assert_eq!(fibfib(1), 0);
/// assert_eq!(fibfib(5), 4);
/// assert_eq!(fibfib(8), 24);
/// ```
pub fn fibfib(n: i64) -> i128 {
    let (mut a, mut b, mut c) = (0_i128, 0_i128, 1_i128);
    for _ in 0..n {
        (a, b, c) = (b, c, a + b + c);
    }
    a
}
