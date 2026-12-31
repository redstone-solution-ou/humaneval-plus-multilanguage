/// Determines whether the length of the intersection of two intervals is a
/// prime number.
///
/// Each interval is a pair of integers `(start, end)`, for example `(1, 2)`.
/// The intervals are closed, which means that `(start, end)` includes both
/// `start` and `end`. For each given interval, it is assumed that its start is
/// less than or equal to its end.
///
/// For example, the intersection of the intervals `(1, 3)` and `(2, 4)` is
/// `(2, 3)`. Its length is 1, which is not a prime number.
///
/// Returns `"YES"` if the length of the intersection is a prime number, and
/// `"NO"` otherwise. If the two intervals don't intersect, returns `"NO"`.
///
/// # Examples
///
/// ```
/// assert_eq!(intersection((1, 2), (2, 3)), "NO");
/// assert_eq!(intersection((-1, 1), (0, 4)), "NO");
/// assert_eq!(intersection((-3, -1), (-5, 5)), "YES");
/// ```
pub fn intersection(interval1: (i64, i64), interval2: (i64, i64)) -> &'static str {
    let start = interval1.0.max(interval2.0);
    let end = interval1.1.min(interval2.1);
    if start <= end && is_prime(end - start) {
        "YES"
    } else {
        "NO"
    }
}

fn is_prime(n: i64) -> bool {
    if n < 2 {
        return false;
    }
    if n % 2 == 0 {
        return n == 2;
    }
    let mut d = 3;
    while d <= n / d {
        if n % d == 0 {
            return false;
        }
        d += 2;
    }
    true
}
