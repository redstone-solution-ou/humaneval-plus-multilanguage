import java.math.BigInteger

/**
 * Converts a non-negative number given in decimal form to binary format.
 *
 * Returns a string in which each character represents a binary digit, '0' or '1',
 * with the extra characters "db" at the beginning and at the end of the string.
 * The extra characters are there to help with the format.
 *
 * Examples:
 * ```
 * decimalToBinary(15.toBigInteger()) // returns "db1111db"
 * decimalToBinary(32.toBigInteger()) // returns "db100000db"
 * ```
 */
fun decimalToBinary(decimal: BigInteger): String {
    return "db${decimal.toString(2)}db"
}
