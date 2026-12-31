public class Solution {

    /**
     * Applies a linear transform to the given numbers, such that the smallest number
     * becomes 0 and the largest becomes 1.
     *
     * <pre>{@code
     * rescaleToUnit(new double[] {1.0, 2.0, 3.0, 4.0, 5.0})
     *     // returns {0.0, 0.25, 0.5, 0.75, 1.0}
     * }</pre>
     *
     * @param numbers the numbers to rescale (at least two elements)
     * @return a new array with the rescaled numbers, in the same order
     */
    public static double[] rescaleToUnit(double[] numbers) {
        double min = Double.POSITIVE_INFINITY;
        double max = Double.NEGATIVE_INFINITY;
        for (double x : numbers) {
            min = Math.min(min, x);
            max = Math.max(max, x);
        }
        double range = max - min;
        double[] result = new double[numbers.length];
        for (int i = 0; i < numbers.length; i++) {
            result[i] = (numbers[i] - min) / range;
        }
        return result;
    }
}
