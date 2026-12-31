public class Solution {

    /**
     * Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians in
     * the last couple of centuries. However, what people don't know is the Tribonacci sequence.
     *
     * <p>The Tribonacci sequence is defined by the recurrence:
     * <pre>
     * tri(1) = 3
     * tri(n) = 1 + n / 2, if n is even.
     * tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
     * </pre>
     *
     * <p>For example:
     * <pre>
     * tri(2) = 1 + (2 / 2) = 2
     * tri(4) = 3
     * tri(3) = tri(2) + tri(1) + tri(4)
     *        = 2 + 3 + 3 = 8
     * </pre>
     *
     * <p>You are given a non-negative integer {@code n}, and you have to return an array of
     * the first {@code n + 1} numbers of the Tribonacci sequence, starting with the one at index 0.
     *
     * <p>Examples:
     * <pre>{@code
     * tri(3) returns {1.0, 3.0, 2.0, 8.0}
     * }</pre>
     *
     * @param n the index of the last number to return, non-negative
     * @return the numbers of the sequence at the indices 0 to {@code n}, inclusive
     */
    public static double[] tri(long n) {
        throw new UnsupportedOperationException("not implemented");
    }
}
