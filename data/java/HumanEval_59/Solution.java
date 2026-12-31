public class Solution {

    /**
     * Returns the largest prime factor of {@code n}.
     *
     * <p>Assume that {@code n > 1} and that {@code n} is not a prime.
     *
     * <pre>{@code
     * largestPrimeFactor(13195L) // returns 29
     * largestPrimeFactor(2048L)  // returns 2
     * }</pre>
     *
     * @param n the number to factor, a composite number greater than 1
     * @return the largest prime factor of {@code n}
     */
    public static long largestPrimeFactor(long n) {
        long remaining = n;
        long largest = 1;
        for (long factor = 2; factor <= remaining / factor; factor++) {
            while (remaining % factor == 0) {
                largest = factor;
                remaining /= factor;
            }
        }
        // Whatever is left above 1 is a prime that is at least as large as every factor found.
        return remaining > 1 ? remaining : largest;
    }
}
