/// Finds the largest prime value in a slice of integers and returns the sum of
/// its decimal digits.
///
/// The slice always contains at least one prime.
///
/// # Examples
///
/// ```
/// assert_eq!(skjkasdkd(&[0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3]), 10);
/// assert_eq!(skjkasdkd(&[1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1]), 25);
/// assert_eq!(skjkasdkd(&[1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3]), 13);
/// assert_eq!(skjkasdkd(&[0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6]), 11);
/// assert_eq!(skjkasdkd(&[0, 81, 12, 3, 1, 21]), 3);
/// assert_eq!(skjkasdkd(&[0, 8, 1, 2, 1, 7]), 7);
/// ```
pub fn skjkasdkd(lst: &[i64]) -> i64 {
    let mut largest = 0;
    for &n in lst {
        if n > largest && is_prime(n) {
            largest = n;
        }
    }
    digit_sum(largest)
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

fn digit_sum(mut n: i64) -> i64 {
    let mut sum = 0;
    while n > 0 {
        sum += n % 10;
        n /= 10;
    }
    sum
}
