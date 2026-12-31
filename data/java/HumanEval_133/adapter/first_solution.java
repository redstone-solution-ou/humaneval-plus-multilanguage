public class Solution {

    /**
     * Rounds each number in the given array up to the nearest integer (its ceiling),
     * and returns the sum of the squares of the rounded numbers.
     *
     * <p>Examples:
     * <pre>{@code
     * sumSquares(new double[] {1, 2, 3})      // returns 14
     * sumSquares(new double[] {1, 4, 9})      // returns 98
     * sumSquares(new double[] {1, 3, 5, 7})   // returns 84
     * sumSquares(new double[] {1.4, 4.2, 0})  // returns 29
     * sumSquares(new double[] {-2.4, 1, 1})   // returns 6
     * }</pre>
     *
     * @param numbers the numbers to round up and square
     * @return the sum of the squares of the rounded numbers, or 0 if the array is empty
     */
    public static long sumSquares(double[] numbers) {
        long sum = 0;
        for (double number : numbers) {
            long rounded = (long) Math.ceil(number);
            sum += rounded * rounded;
        }
        return sum;
    }
}
