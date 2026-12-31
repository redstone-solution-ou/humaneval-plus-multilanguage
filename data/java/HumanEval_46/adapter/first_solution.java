import java.math.BigInteger;

public class Solution {

    /**
     * Computes the n-th element of the Fib4 number sequence.
     *
     * <p>The Fib4 number sequence is a sequence similar to the Fibonacci sequence that is
     * defined as follows:
     * <pre>{@code
     * fib4(0) -> 0
     * fib4(1) -> 0
     * fib4(2) -> 2
     * fib4(3) -> 0
     * fib4(n) -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
     * }</pre>
     *
     * <p>Compute the element efficiently, and do not use recursion. The elements grow quickly,
     * so the result is a {@code BigInteger}.
     *
     * <p>Examples:
     * <pre>{@code
     * fib4(5) returns 4
     * fib4(6) returns 8
     * fib4(7) returns 14
     * }</pre>
     *
     * @param n the zero-based index of the element, non-negative
     * @return the n-th element of the Fib4 number sequence
     */
    public static BigInteger fib4(long n) {
        BigInteger a = BigInteger.ZERO;
        BigInteger b = BigInteger.ZERO;
        BigInteger c = BigInteger.TWO;
        BigInteger d = BigInteger.ZERO;
        for (long i = 0; i < n; i++) {
            BigInteger next = a.add(b).add(c).add(d);
            a = b;
            b = c;
            c = d;
            d = next;
        }
        return a;
    }
}
