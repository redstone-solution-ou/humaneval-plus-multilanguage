public class Solution {

    /**
     * For a given array of input numbers, calculates the Mean Absolute Deviation
     * around the mean of this dataset.
     *
     * <p>Mean Absolute Deviation is the average absolute difference between each
     * element and a centerpoint (the mean in this case):
     * MAD = average | x - x_mean |
     *
     * <pre>{@code
     * meanAbsoluteDeviation(new double[] {1.0, 2.0, 3.0, 4.0}) // returns 1.0
     * }</pre>
     *
     * @param numbers the input numbers
     * @return the mean absolute deviation of the numbers around their mean
     */
    public static double meanAbsoluteDeviation(double[] numbers) {
        double sum = 0.0;
        for (double x : numbers) {
            sum += x;
        }
        double mean = sum / numbers.length;

        double deviation = 0.0;
        for (double x : numbers) {
            deviation += Math.abs(x - mean);
        }
        return deviation / numbers.length;
    }
}
