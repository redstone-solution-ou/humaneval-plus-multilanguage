public class Solution {

    /**
     * Returns the sum of the decimal digits of {@code n}, written in binary.
     *
     * <p>Examples:
     * <pre>{@code
     * solve(1000L) // the sum of the digits is 1, returns "1"
     * solve(150L)  // the sum of the digits is 6, returns "110"
     * solve(147L)  // the sum of the digits is 12, returns "1100"
     * }</pre>
     *
     * @param n a non-negative integer, {@code 0 <= n <= 10000}
     * @return the binary representation of the sum of the decimal digits of {@code n},
     *         without a prefix or leading zeros ({@code "0"} when the sum is 0)
     */
    public static String solve(long n) {
        long sum = 0;
        for (long rest = n; rest > 0; rest /= 10) {
            sum += rest % 10;
        }
        return Long.toBinaryString(sum);
    }
}
