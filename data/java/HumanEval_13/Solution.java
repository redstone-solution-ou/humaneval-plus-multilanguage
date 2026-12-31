public class Solution {

    /**
     * Returns the greatest common divisor of two integers {@code a} and {@code b}.
     *
     * <pre>{@code
     * greatestCommonDivisor(3, 5)   // returns 1
     * greatestCommonDivisor(25, 15) // returns 5
     * }</pre>
     *
     * @param a the first integer
     * @param b the second integer
     * @return the greatest common divisor of {@code a} and {@code b}
     */
    public static long greatestCommonDivisor(long a, long b) {
        while (b != 0) {
            long remainder = a % b;
            a = b;
            b = remainder;
        }
        return Math.abs(a);
    }
}
