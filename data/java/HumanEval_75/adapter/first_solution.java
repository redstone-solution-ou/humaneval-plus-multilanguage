public class Solution {

    /**
     * Returns {@code true} if the given number is the product of exactly 3 prime numbers
     * (not necessarily distinct), and {@code false} otherwise.
     *
     * <p>The number {@code a} is less than 100. It can be zero or negative, and the result
     * is then {@code false}.
     *
     * <p>Example:
     * <pre>{@code
     * isMultiplyPrime(30) == true   // 30 = 2 * 3 * 5
     * }</pre>
     *
     * @param a the number to check, less than 100
     * @return {@code true} if {@code a} is the product of 3 prime numbers
     */
    public static boolean isMultiplyPrime(long a) {
        if (a < 2) {
            return false;
        }
        long rest = a;
        int factors = 0;
        for (long p = 2; p * p <= rest; p++) {
            while (rest % p == 0) {
                rest /= p;
                factors++;
            }
        }
        if (rest > 1) {
            factors++;
        }
        return factors == 3;
    }
}
