public class Solution {

    /**
     * Returns {@code true} if all numbers in the array {@code numbers} are
     * strictly below the threshold {@code threshold}.
     *
     * <pre>{@code
     * belowThreshold(new double[] {1, 2, 4, 10}, 100) // returns true
     * belowThreshold(new double[] {1, 20, 4, 10}, 5)  // returns false
     * }</pre>
     *
     * @param numbers   the numbers to check
     * @param threshold the threshold to compare the numbers with
     * @return {@code true} if every number is below the threshold, {@code false} otherwise
     */
    public static boolean belowThreshold(double[] numbers, double threshold) {
        for (double number : numbers) {
            if (number >= threshold) {
                return false;
            }
        }
        return true;
    }
}
