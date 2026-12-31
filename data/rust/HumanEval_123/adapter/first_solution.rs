/// Given a positive integer `n`, returns a sorted vector of the odd numbers in
/// its Collatz sequence.
///
/// The Collatz conjecture is a conjecture in mathematics that concerns a
/// sequence defined as follows: start with any positive integer `n`. Then each
/// term is obtained from the previous term as follows: if the previous term is
/// even, the next term is one half of the previous term. If the previous term
/// is odd, the next term is 3 times the previous term plus 1. The conjecture is
/// that no matter what the value of `n`, the sequence will always reach 1.
///
/// # Notes
///
/// 1. The Collatz sequence of 1 is `[1]`.
/// 2. The returned vector is sorted in increasing order.
/// 3. Every odd number of the sequence fits in an `i128`, but an even term may
///    be too large for one.
///
/// # Examples
///
/// ```
/// // The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1],
/// // so the odd numbers are only 1 and 5.
/// assert_eq!(get_odd_collatz(5), vec![1, 5]);
/// ```
pub fn get_odd_collatz(n: i128) -> Vec<i128> {
    assert!(n > 0, "n must be positive");

    let mut odds = vec![1];
    let mut term = n.unsigned_abs();
    while term != 1 {
        if term % 2 == 0 {
            term /= 2;
        } else {
            odds.push(i128::try_from(term).expect("odd term must fit in an i128"));
            // (3 * term + 1) / 2, without computing 3 * term + 1, which may overflow.
            term += term / 2 + 1;
        }
    }
    odds.sort_unstable();
    odds
}
