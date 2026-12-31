import kotlin.math.abs

/**
 * Returns the greatest common divisor of the two integers [a] and [b].
 *
 * Examples:
 * ```
 * greatestCommonDivisor(3L, 5L) // 1L
 * greatestCommonDivisor(25L, 15L) // 5L
 * ```
 */
fun greatestCommonDivisor(a: Long, b: Long): Long = gcd(abs(a), abs(b))

private tailrec fun gcd(x: Long, y: Long): Long = if (y == 0L) x else gcd(y, x % y)
