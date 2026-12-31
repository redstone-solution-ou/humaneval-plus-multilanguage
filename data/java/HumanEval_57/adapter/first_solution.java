public class Solution {

    /**
     * Returns {@code true} if the elements of the array are monotonically
     * increasing or decreasing. Equal neighboring elements are allowed.
     *
     * <pre>{@code
     * monotonic(new long[] {1, 2, 4, 20})  // returns true
     * monotonic(new long[] {1, 20, 4, 10}) // returns false
     * monotonic(new long[] {4, 1, 0, -10}) // returns true
     * }</pre>
     *
     * @param numbers the array to check
     * @return {@code true} if the array is monotonic, {@code false} otherwise
     */
    public static boolean monotonic(long[] numbers) {
        boolean increasing = true;
        boolean decreasing = true;
        for (int i = 1; i < numbers.length; i++) {
            if (numbers[i] < numbers[i - 1]) {
                increasing = false;
            }
            if (numbers[i] > numbers[i - 1]) {
                decreasing = false;
            }
        }
        return increasing || decreasing;
    }
}
