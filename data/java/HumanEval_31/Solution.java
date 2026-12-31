public class Solution {

    /**
     * Returns whether the given number is prime.
     *
     * <pre>{@code
     * isPrime(6)      // false
     * isPrime(101)    // true
     * isPrime(11)     // true
     * isPrime(13441)  // true
     * isPrime(61)     // true
     * isPrime(4)      // false
     * isPrime(1)      // false
     * }</pre>
     *
     * @param n the number to test; it may be zero or negative
     * @return {@code true} if {@code n} is prime, and {@code false} otherwise
     */
    public static boolean isPrime(long n) {
        if (n < 2) {
            return false;
        }
        if (n < 4) {
            return true;
        }
        if (n % 2 == 0 || n % 3 == 0) {
            return false;
        }
        for (long d = 5; d <= n / d; d += 6) {
            if (n % d == 0 || n % (d + 2) == 0) {
                return false;
            }
        }
        return true;
    }
}
