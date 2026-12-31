/// Returns a vector of size `n` such that, for each `i` from 1 to `n`, the
/// `i`-th value (counting from 1) is the factorial of `i` if `i` is even, or
/// the sum of the numbers from 1 to `i` otherwise.
///
/// The factorial of `i` is the product of the numbers from 1 to `i`
/// (`1 * 2 * ... * i`).
///
/// `n` is non-negative, and every value of the result fits in an `i128`
/// (that is, `n <= 33`).
///
/// # Examples
///
/// ```
/// assert_eq!(f(5), vec![1, 2, 6, 24, 15]);
/// ```
pub fn f(n: i64) -> Vec<i128> {
    let mut factorial: i128 = 1;
    let mut sum: i128 = 0;
    (1..=i128::from(n))
        .map(|i| {
            factorial *= i;
            sum += i;
            if i % 2 == 0 { factorial } else { sum }
        })
        .collect()
}
