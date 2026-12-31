import java.math.BigInteger;

public class Solution {

    /**
     * Returns the {@code n}-th number that is both a Fibonacci number and prime.
     *
     * <p>Examples:
     * <pre>{@code
     * primeFib(1) // returns 2
     * primeFib(2) // returns 3
     * primeFib(3) // returns 5
     * primeFib(4) // returns 13
     * primeFib(5) // returns 89
     * }</pre>
     *
     * @param n the 1-based position in the increasing sequence of prime Fibonacci
     *          numbers; the result is guaranteed to fit in a {@code long}
     * @return the {@code n}-th prime Fibonacci number
     */
    public static long primeFib(long n) {
        if (n < 1) {
            throw new IllegalArgumentException("n must be positive");
        }
        long previous = 1;
        long current = 2;
        long remaining = n;
        while (true) {
            if (isPrime(current)) {
                remaining--;
                if (remaining == 0) {
                    return current;
                }
            }
            long next = Math.addExact(previous, current);
            previous = current;
            current = next;
        }
    }

    private static boolean isPrime(long value) {
        return value >= 2 && BigInteger.valueOf(value).isProbablePrime(100);
    }
}
