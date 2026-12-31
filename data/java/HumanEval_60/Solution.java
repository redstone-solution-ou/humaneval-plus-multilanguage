public class Solution {

    /**
     * Returns the sum of the integers from 1 to {@code n}, inclusive.
     *
     * <pre>{@code
     * sumToN(30)  // 465
     * sumToN(100) // 5050
     * sumToN(5)   // 15
     * sumToN(10)  // 55
     * sumToN(1)   // 1
     * }</pre>
     *
     * @param n the last integer of the sum
     * @return the sum of the integers from 1 to {@code n}
     */
    public static long sumToN(long n) {
        if (n <= 0) {
            return 0L;
        }
        return n % 2 == 0 ? (n / 2) * (n + 1) : ((n + 1) / 2) * n;
    }
}
