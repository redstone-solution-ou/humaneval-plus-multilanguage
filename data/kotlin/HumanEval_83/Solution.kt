import java.math.BigInteger

/**
 * Given a positive integer [n], returns the count of the [n]-digit
 * positive integers that start or end with 1.
 */
fun startsOneEnds(n: Long): BigInteger {
    if (n == 1L) return BigInteger.ONE
    // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
    // The total is (10 + 9 - 1) * 10^(n-2).
    return BigInteger.valueOf(18L) * BigInteger.TEN.pow(Math.toIntExact(n - 2))
}
