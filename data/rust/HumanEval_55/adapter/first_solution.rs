/// Returns the `n`-th Fibonacci number.
///
/// # Examples
///
/// ```
/// assert_eq!(fib(10), 55);
/// assert_eq!(fib(1), 1);
/// assert_eq!(fib(8), 21);
/// ```
pub fn fib(n: i64) -> i64 {
    let mut previous: i64 = 1;
    let mut current: i64 = 0;
    for _ in 0..n {
        let next = previous + current;
        previous = current;
        current = next;
    }
    current
}
