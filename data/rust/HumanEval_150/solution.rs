/// Returns `x` if `n` is a prime number, and `y` otherwise.
///
/// # Examples
///
/// ```
/// assert_eq!(x_or_y(7, 34, 12), 34);
/// assert_eq!(x_or_y(15, 8, 5), 5);
/// ```
pub fn x_or_y(n: i64, x: i64, y: i64) -> i64 {
    if is_prime(n) { x } else { y }
}

fn is_prime(n: i64) -> bool {
    if n < 2 {
        return false;
    }
    let mut d = 2;
    while d <= n / d {
        if n % d == 0 {
            return false;
        }
        d += 1;
    }
    true
}
