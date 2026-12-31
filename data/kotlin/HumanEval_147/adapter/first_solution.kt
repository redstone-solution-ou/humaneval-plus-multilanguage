/**
 * You are given a positive integer [n]. Consider the integer array `a` of length [n], indexed from 1,
 * where `a[i] = i * i - i + 1` for each `i` (1 ≤ i ≤ n).
 *
 * Returns the number of triples `(a[i], a[j], a[k])` of `a` where `i < j < k`
 * and `a[i] + a[j] + a[k]` is a multiple of 3.
 *
 * Example:
 * ```
 * getMaxTriples(5L) // 1L
 * ```
 * Explanation: `a = [1, 3, 7, 13, 21]`, and the only valid triple is `(1, 7, 13)`.
 */
fun getMaxTriples(n: Long): Long {
    // a[i] % 3 is 0 when i % 3 == 2, and 1 otherwise. A sum of three such
    // remainders is a multiple of 3 only when all three are equal.
    val zeros = (n + 1) / 3
    val ones = n - zeros
    return chooseThree(zeros) + chooseThree(ones)
}

private fun chooseThree(m: Long): Long =
    if (m < 3) 0L else m * (m - 1) / 2 * (m - 2) / 3
