public class Solution {

    /**
     * Returns the value of {@code x} if {@code n} is a prime number, and the value of
     * {@code y} otherwise.
     *
     * <p>Examples:
     * <pre>{@code
     * xOrY(7, 34, 12) == 34
     * xOrY(15, 8, 5) == 5
     * }</pre>
     *
     * @param n the number to test for primality; it can be zero or negative, and then it is not prime
     * @param x the value to return if {@code n} is prime
     * @param y the value to return if {@code n} is not prime
     * @return {@code x} if {@code n} is prime, {@code y} otherwise
     */
    public static long xOrY(long n, long x, long y) {
        return isPrime(n) ? x : y;
    }

    private static boolean isPrime(long n) {
        if (n < 2) {
            return false;
        }
        if (n % 2 == 0) {
            return n == 2;
        }
        for (long d = 3; d <= n / d; d += 2) {
            if (n % d == 0) {
                return false;
            }
        }
        return true;
    }
}
