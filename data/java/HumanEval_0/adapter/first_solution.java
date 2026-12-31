public class Solution {

    /**
     * Checks if any two numbers in the given array are closer to each other than
     * the given threshold.
     *
     * <pre>{@code
     * hasCloseElements(new double[] {1.0, 2.0, 3.0}, 0.5)
     * // returns false
     * hasCloseElements(new double[] {1.0, 2.8, 3.0, 4.0, 5.0, 2.0}, 0.3)
     * // returns true
     * }</pre>
     *
     * @param numbers the numbers to compare with each other
     * @param threshold the distance that two numbers must be strictly below to be close
     * @return {@code true} if at least two elements are closer than {@code threshold},
     *         {@code false} otherwise
     */
    public static boolean hasCloseElements(double[] numbers, double threshold) {
        for (int i = 0; i < numbers.length; i++) {
            for (int j = i + 1; j < numbers.length; j++) {
                if (Math.abs(numbers[i] - numbers[j]) < threshold) {
                    return true;
                }
            }
        }
        return false;
    }
}
