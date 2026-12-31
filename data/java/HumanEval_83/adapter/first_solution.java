import java.math.BigInteger;

public class Solution {

    /**
     * Given a positive integer {@code n}, returns the count of the {@code n}-digit
     * positive integers that start or end with 1.
     *
     * @param n the number of digits, a positive integer
     * @return the count of the {@code n}-digit positive integers that start or end with 1
     */
    public static BigInteger startsOneEnds(long n) {
        if (n == 1) {
            return BigInteger.ONE;
        }
        // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
        // The total is (10 + 9 - 1) * 10^(n-2).
        return BigInteger.TEN.pow(Math.toIntExact(n - 2)).multiply(BigInteger.valueOf(18));
    }
}
