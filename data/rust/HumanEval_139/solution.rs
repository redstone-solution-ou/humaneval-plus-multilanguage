/// Returns the Brazilian factorial of `n`, which is defined as:
///
/// `brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!`
///
/// where `n > 0`.
///
/// The function receives an integer and returns the special factorial of this
/// integer. You may assume that the result fits in an `i128`.
///
/// # Examples
///
/// ```
/// assert_eq!(special_factorial(4), 288);
/// ```
pub fn special_factorial(n: i64) -> i128 {
    let mut factorial: i128 = 1;
    let mut result: i128 = 1;
    for i in 1..=i128::from(n) {
        factorial *= i;
        result *= factorial;
    }
    result
}
