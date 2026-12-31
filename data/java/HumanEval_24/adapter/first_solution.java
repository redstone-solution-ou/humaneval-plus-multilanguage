public class Solution {

    /**
     * Returns the largest divisor of {@code n} that is smaller than {@code n}.
     *
     * <p>Example:
     * <pre>{@code
     * largestDivisor(15) // returns 5
     * }</pre>
     *
     * @param n the number to examine, at least 2
     * @return the largest number smaller than {@code n} that divides {@code n} evenly
     */
    public static long largestDivisor(long n) {
        // The largest proper divisor is n divided by its smallest prime factor.
        for (long factor = 2; factor <= n / factor; factor++) {
            if (n % factor == 0) {
                return n / factor;
            }
        }
        return 1;
    }
}
