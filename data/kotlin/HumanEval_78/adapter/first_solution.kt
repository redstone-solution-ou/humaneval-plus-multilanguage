/**
 * Counts the hexadecimal digits of [num] that are prime numbers.
 *
 * A prime number (or a prime) is a natural number greater than 1 that is not
 * a product of two smaller natural numbers: 2, 3, 5, 7, 11, 13, 17, ...
 *
 * The hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F,
 * so the digits to count are 2, 3, 5, 7, B (decimal 11) and D (decimal 13).
 *
 * You may assume that the input is always a correct hexadecimal number or an
 * empty string, and that the symbols A, B, C, D, E, F are always uppercase.
 *
 * Examples:
 * ```
 * hexKey("AB") == 1L
 * hexKey("1077E") == 2L
 * hexKey("ABED1A33") == 4L
 * hexKey("123456789ABCDEF0") == 6L
 * hexKey("2020") == 2L
 * ```
 *
 * @param num a hexadecimal number, or an empty string
 * @return the number of prime digits in [num]
 */
fun hexKey(num: String): Long {
    return num.count { it in "2357BD" }.toLong()
}
