public class Solution {

    /**
     * Returns the maximum element in the array.
     *
     * <pre>{@code
     * maxElement(new double[] {1, 2, 3})                               // returns 3.0
     * maxElement(new double[] {5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}) // returns 123.0
     * }</pre>
     *
     * @param numbers a non-empty array of numbers
     * @return the largest value in {@code numbers}
     */
    public static double maxElement(double[] numbers) {
        double max = numbers[0];
        for (int i = 1; i < numbers.length; i++) {
            max = Math.max(max, numbers[i]);
        }
        return max;
    }
}
