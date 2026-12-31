public class Solution {

    /**
     * From a supplied array of numbers (of length at least two), selects the two that are the
     * closest to each other and returns them in order (smaller number, larger number).
     *
     * <p>If several pairs are equally close, the pair that comes first in the array is returned:
     * the one with the smallest index of its first element, then of its second element.
     *
     * <pre>{@code
     * findClosestElements(new double[] {1.0, 2.0, 3.0, 4.0, 5.0, 2.2}) // returns {2.0, 2.2}
     * findClosestElements(new double[] {1.0, 2.0, 3.0, 4.0, 5.0, 2.0}) // returns {2.0, 2.0}
     * }</pre>
     *
     * @param numbers the numbers to search, at least two
     * @return an array of length two: the smaller number, then the larger number
     */
    public static double[] findClosestElements(double[] numbers) {
        double first = numbers[0];
        double second = numbers[1];
        double minDistance = Math.abs(first - second);
        for (int i = 0; i < numbers.length; i++) {
            for (int j = i + 1; j < numbers.length; j++) {
                double distance = Math.abs(numbers[i] - numbers[j]);
                if (distance < minDistance) {
                    minDistance = distance;
                    first = numbers[i];
                    second = numbers[j];
                }
            }
        }
        return new double[] {Math.min(first, second), Math.max(first, second)};
    }
}
