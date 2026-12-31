/**
 * You are given two intervals, where each interval is a pair of integers.
 * For example, `interval = Pair(start, end) = Pair(1L, 2L)`.
 *
 * The given intervals are closed, which means that the interval `(start, end)`
 * includes both start and end.
 * For each given interval, it is assumed that its start is less than or equal to its end.
 *
 * Your task is to determine whether the length of the intersection of these two
 * intervals is a prime number.
 *
 * For example, the intersection of the intervals `(1, 3)` and `(2, 4)` is `(2, 3)`,
 * whose length is 1, which is not a prime number.
 *
 * If the length of the intersection is a prime number, return `"YES"`,
 * otherwise, return `"NO"`.
 * If the two intervals don't intersect, return `"NO"`.
 *
 * Examples:
 * ```
 * intersection(Pair(1L, 2L), Pair(2L, 3L)) == "NO"
 * intersection(Pair(-1L, 1L), Pair(0L, 4L)) == "NO"
 * intersection(Pair(-3L, -1L), Pair(-5L, 5L)) == "YES"
 * ```
 */
fun intersection(interval1: Pair<Long, Long>, interval2: Pair<Long, Long>): String {
    val start = maxOf(interval1.first, interval2.first)
    val end = minOf(interval1.second, interval2.second)
    return if (end > start && isPrime(end - start)) "YES" else "NO"
}

private fun isPrime(n: Long): Boolean {
    if (n < 2L) return false
    if (n < 4L) return true
    if (n % 2L == 0L) return false
    var divisor = 3L
    while (divisor <= n / divisor) {
        if (n % divisor == 0L) return false
        divisor += 2L
    }
    return true
}
