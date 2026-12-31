/**
 * Evaluates whether the given number [n] can be written as the sum of exactly 4 positive even numbers.
 *
 * Examples:
 * ```
 * isEqualToSumEven(4L) == false
 * isEqualToSumEven(6L) == false
 * isEqualToSumEven(8L) == true
 * ```
 */
fun isEqualToSumEven(n: Long): Boolean {
    return n >= 8L && n % 2L == 0L
}
