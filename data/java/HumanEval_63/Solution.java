import java.math.BigInteger;

public class Solution {

    /**
     * Computes the {@code n}-th element of the FibFib number sequence.
     *
     * <p>The FibFib number sequence is a sequence similar to the Fibonacci sequence
     * that is defined as follows:
     * <pre>{@code
     * fibfib(0) == 0
     * fibfib(1) == 0
     * fibfib(2) == 1
     * fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
     * }</pre>
     *
     * <p>The computation must be efficient. The result can exceed the range of a
     * {@code long}, so it is returned as a {@link BigInteger}.
     *
     * <p>Examples:
     * <pre>{@code
     * fibfib(1) returns 0
     * fibfib(5) returns 4
     * fibfib(8) returns 24
     * }</pre>
     *
     * @param n the zero-based index of the element, non-negative
     * @return the {@code n}-th element of the FibFib number sequence
     */
    public static BigInteger fibfib(long n) {
        BigInteger a = BigInteger.ZERO;
        BigInteger b = BigInteger.ZERO;
        BigInteger c = BigInteger.ONE;
        for (long i = 0; i < n; i++) {
            BigInteger next = a.add(b).add(c);
            a = b;
            b = c;
            c = next;
        }
        return a;
    }
}
