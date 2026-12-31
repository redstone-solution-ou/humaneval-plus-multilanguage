public class Solution {

    /**
     * Given a non-empty array of integers, returns the sum of the even elements
     * that are at odd indices (indices are zero-based).
     *
     * <p>Examples:
     * <pre>{@code
     * add(new long[] {4, 2, 6, 7}) // returns 2
     * }</pre>
     *
     * @param numbers a non-empty array of integers
     * @return the sum of the even elements at odd indices, or 0 if there are none
     */
    public static long add(long[] numbers) {
        long sum = 0;
        for (int i = 1; i < numbers.length; i += 2) {
            if (numbers[i] % 2 == 0) {
                sum += numbers[i];
            }
        }
        return sum;
    }
}
