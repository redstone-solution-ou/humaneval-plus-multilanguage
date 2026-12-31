public class Solution {

    /**
     * Returns the rolling maximum of the given integers: the element at index {@code i} of the
     * result is the largest of the elements of {@code numbers} from index 0 to index {@code i},
     * inclusive.
     *
     * <p>Examples:
     * <pre>{@code
     * rollingMax(new long[] {1, 2, 3, 2, 3, 4, 2}) // returns {1, 2, 3, 3, 3, 4, 4}
     * }</pre>
     *
     * @param numbers the integers, possibly empty
     * @return a new array of the same length that holds the maximum found so far at each position
     */
    public static long[] rollingMax(long[] numbers) {
        long[] result = new long[numbers.length];
        long max = Long.MIN_VALUE;
        for (int i = 0; i < numbers.length; i++) {
            max = Math.max(max, numbers[i]);
            result[i] = max;
        }
        return result;
    }
}
