module Solution

/// The number of ways to choose 3 items among k items.
let private chooseThree (k: int64) : int64 =
    k * (k - 1L) * (k - 2L) / 6L

/// You are given a positive integer n. Consider the integer array a of length n where,
/// for each i (1 ≤ i ≤ n), the value of a[i] is i * i - i + 1 (indices start at 1).
/// Return the number of triples (a[i], a[j], a[k]) of a where i < j < k
/// and a[i] + a[j] + a[k] is a multiple of 3.
///
/// Example:
///
///     getMaxTriples 5L = 1L
///
/// Explanation: a = [1; 3; 7; 13; 21], and the only valid triple is (1, 7, 13).
let getMaxTriples (n: int64) : int64 =
    // a[i] is a multiple of 3 when i % 3 = 2, and a[i] % 3 = 1 otherwise.
    // A sum of three such values is a multiple of 3 only when all the remainders are equal.
    let zeros = (n + 1L) / 3L
    let ones = n - zeros
    chooseThree zeros + chooseThree ones
