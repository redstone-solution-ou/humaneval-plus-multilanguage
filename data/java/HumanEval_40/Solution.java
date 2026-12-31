public class Solution {

    /**
     * Returns whether the array contains three elements at distinct positions
     * that sum to zero.
     *
     * <p>Equal values at different positions count as distinct elements.
     *
     * <p>Examples:
     * <pre>{@code
     * triplesSumToZero(new long[] {1, 3, 5, 0})         // false
     * triplesSumToZero(new long[] {1, 3, -2, 1})        // true
     * triplesSumToZero(new long[] {1, 2, 3, 7})         // false
     * triplesSumToZero(new long[] {2, 4, -5, 3, 9, 7})  // true
     * triplesSumToZero(new long[] {1})                  // false
     * }</pre>
     *
     * @param numbers the integers to search
     * @return {@code true} if three distinct elements of the array sum to zero,
     *         {@code false} otherwise
     */
    public static boolean triplesSumToZero(long[] numbers) {
        for (int i = 0; i < numbers.length; i++) {
            for (int j = i + 1; j < numbers.length; j++) {
                for (int k = j + 1; k < numbers.length; k++) {
                    if (numbers[i] + numbers[j] + numbers[k] == 0) {
                        return true;
                    }
                }
            }
        }
        return false;
    }
}
