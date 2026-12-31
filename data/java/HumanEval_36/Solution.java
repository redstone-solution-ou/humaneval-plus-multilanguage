public class Solution {
    /**
     * Returns the number of times the digit 7 appears in the non-negative integers
     * less than {@code n} that are divisible by 11 or 13.
     *
     * <pre>{@code
     * fizzBuzz(50) // 0
     * fizzBuzz(78) // 2
     * fizzBuzz(79) // 3
     * }</pre>
     *
     * @param n the exclusive upper bound
     * @return the total count of the digit 7 in those integers
     */
    public static long fizzBuzz(long n) {
        long count = 0;
        for (long i = 0; i < n; i++) {
            if (i % 11 == 0 || i % 13 == 0) {
                count += countSevens(i);
            }
        }
        return count;
    }

    private static long countSevens(long value) {
        long count = 0;
        for (long rest = value; rest > 0; rest /= 10) {
            if (rest % 10 == 7) {
                count++;
            }
        }
        return count;
    }
}
