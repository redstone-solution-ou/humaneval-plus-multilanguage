/// Given a positive integer `n`, returns the count of the `n`-digit positive
/// integers that start or end with 1.
///
/// The result is guaranteed to fit in an `i128`.
pub fn starts_one_ends(n: i64) -> i128 {
    if n == 1 {
        1
    } else {
        // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
        // The total is (10 + 9 - 1) * 10^(n-2).
        18 * 10_i128.pow((n - 2) as u32)
    }
}
