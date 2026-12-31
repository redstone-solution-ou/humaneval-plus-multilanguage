import java.math.BigInteger

/**
 * Transforms the entries of [numbers] according to their (zero-based) index and returns the sum
 * of all resulting entries:
 *
 * - an entry whose index is a multiple of 3 is squared;
 * - an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
 * - an entry whose index is not a multiple of 3 or 4 is left unchanged.
 *
 * The result is a [BigInteger], because the squares, the cubes and their sum may not fit in a [Long].
 *
 * Examples:
 * ```
 * sumSquares(listOf(1L, 2L, 3L)) // 6
 * sumSquares(emptyList()) // 0
 * sumSquares(listOf(-1L, -5L, 2L, -1L, -5L)) // -126
 * ```
 */
fun sumSquares(numbers: List<Long>): BigInteger {
    TODO("not implemented")
}
