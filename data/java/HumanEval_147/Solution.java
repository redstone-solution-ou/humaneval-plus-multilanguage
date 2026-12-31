public class Solution {

    /**
     * You are given a positive integer {@code n}. Consider the integer array {@code a} of
     * length {@code n} where, for each {@code i} (1 ≤ i ≤ n, using 1-based indices),
     * {@code a[i] = i * i - i + 1}.
     *
     * <p>Returns the number of triples {@code (a[i], a[j], a[k])} of {@code a} where
     * {@code i < j < k} and {@code a[i] + a[j] + a[k]} is a multiple of 3.
     *
     * <p>Example:
     * <pre>{@code
     * getMaxTriples(5) // returns 1
     * }</pre>
     * Explanation: {@code a = [1, 3, 7, 13, 21]}, and the only valid triple is
     * {@code (1, 7, 13)}.
     *
     * @param n the length of the array, a positive integer
     * @return the number of valid triples
     */
    public static long getMaxTriples(long n) {
        // a[i] mod 3 is 0 when i mod 3 == 2, and 1 otherwise. A sum of three such
        // values is a multiple of 3 only when all three remainders are equal.
        long zeros = (n + 1) / 3;
        long ones = n - zeros;
        return chooseThree(zeros) + chooseThree(ones);
    }

    private static long chooseThree(long m) {
        if (m < 3) {
            return 0;
        }
        return m * (m - 1) / 2 * (m - 2) / 3;
    }
}
