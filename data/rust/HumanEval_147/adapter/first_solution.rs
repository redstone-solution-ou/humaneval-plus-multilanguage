/// You are given a positive integer `n`. Consider the integer array `a` of
/// length `n` where, for each `i` (1 ≤ `i` ≤ `n`, counting positions from 1),
/// `a[i] = i * i - i + 1`.
///
/// Returns the number of triples `(a[i], a[j], a[k])` of `a` where
/// `i < j < k` and `a[i] + a[j] + a[k]` is a multiple of 3.
///
/// # Examples
///
/// ```
/// // a = [1, 3, 7, 13, 21]
/// // The only valid triple is (1, 7, 13).
/// assert_eq!(get_max_triples(5), 1);
/// ```
pub fn get_max_triples(n: i64) -> i64 {
    // a[i] is a multiple of 3 when i % 3 == 2, and is 1 modulo 3 otherwise.
    // A sum of three elements is a multiple of 3 only when all three elements
    // have the same remainder.
    let zeros = (n + 1) / 3;
    let ones = n - zeros;
    choose_three(zeros) + choose_three(ones)
}

/// Number of ways to choose 3 items out of `m` (with `m >= 0`).
fn choose_three(m: i64) -> i64 {
    if m < 3 {
        0
    } else {
        m * (m - 1) / 2 * (m - 2) / 3
    }
}
